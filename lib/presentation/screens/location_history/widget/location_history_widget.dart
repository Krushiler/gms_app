import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart' as map;
import 'package:flutter_map_animations/flutter_map_animations.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/models/location_log_entry.dart';
import 'package:gms_app/generated/l10n.dart';
import 'package:gms_app/presentation/screens/location_history/bloc/location_history_bloc.dart';
import 'package:gms_app/presentation/theme/app_colors.dart';
import 'package:gms_app/presentation/util/map_point_animator.dart';
import 'package:gms_app/presentation/util/user_style.dart';
import 'package:gms_app/presentation/widgets/app_avatar.dart';
import 'package:gms_app/presentation/widgets/friend_pin.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:latlong2/latlong.dart';
import 'package:gms_app/config.dart' as app_config;

class LocationHistoryWidget extends StatefulWidget {
  const LocationHistoryWidget({super.key});

  @override
  State<LocationHistoryWidget> createState() => _LocationHistoryWidgetState();
}

class _LocationHistoryWidgetState extends State<LocationHistoryWidget> with TickerProviderStateMixin {
  final mapController = map.MapController();
  var _mapReady = false;
  late final mapPointAnimator = MapPointAnimator<int>(vsync: this);

  static const _tiles = 'https://basemaps.cartocdn.com/rastertiles/voyager/{z}/{x}/{y}.png?key=${app_config.Config.mapKey}';

  @override
  void dispose() {
    mapPointAnimator.dispose();
    super.dispose();
  }

  void _fitToState(LocationHistoryState state) {
    if (!_mapReady) return;
    final pin = state.friendPin;
    final points = [
      for (final entry in state.entries) LatLng(entry.latitude, entry.longitude),
      if (pin != null) LatLng(pin.latitude, pin.longitude),
    ];
    if (points.isEmpty) return;
    if (points.length == 1) {
      mapController.move(points.first, 15);
      return;
    }
    mapController.fitCamera(
      map.CameraFit.bounds(
        bounds: map.LatLngBounds.fromPoints(points),
        padding: const EdgeInsets.fromLTRB(48, 120, 48, 48),
        maxZoom: 16,
      ),
    );
  }

  LocationLogEntry? _entryNear(List<LocationLogEntry> entries, LatLng point) {
    if (entries.isEmpty) return null;
    final tap = mapController.camera.latLngToScreenOffset(point);
    LocationLogEntry? nearest;
    var best = double.infinity;
    for (final entry in entries) {
      final offset = mapController.camera.latLngToScreenOffset(LatLng(entry.latitude, entry.longitude));
      final dx = offset.dx - tap.dx;
      final dy = offset.dy - tap.dy;
      final distance = math.sqrt(dx * dx + dy * dy);
      if (distance < best) {
        best = distance;
        nearest = entry;
      }
    }
    if (best > 32) return null;
    return nearest;
  }

  Future<void> _openRangeSheet(LocationHistoryState state) async {
    final result = await showModalBottomSheet<_HistoryRange>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => _HistoryRangeSheet(initialFrom: state.from, initialTo: state.to),
    );
    if (!mounted || result == null) return;
    context.read<LocationHistoryBloc>().add(
      LocationHistoryRangeChanged(from: result.from, to: result.to),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LocationHistoryBloc, LocationHistoryState>(
      listener: (context, state) {
        final pin = state.friendPin;
        if (pin != null) {
          mapPointAnimator.update(pin.user.id, LatLng(pin.latitude, pin.longitude));
        }
      },
      child: BlocConsumer<LocationHistoryBloc, LocationHistoryState>(
        listenWhen: (previous, current) =>
            previous.entries != current.entries || (previous.friendPin == null && current.friendPin != null),
        listener: (context, state) => _fitToState(state),
        builder: (context, state) {
          final selected = state.selectedEntry;
          final pin = state.friendPin;

          return Scaffold(
            backgroundColor: AppColors.canvas,
            body: Column(
              children: [
                _HistoryHeader(
                  friend: state.friend,
                  from: state.from,
                  to: state.to,
                  onRangeTap: () => _openRangeSheet(state),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      AnimatedBuilder(
                        animation: mapPointAnimator.getMergedListenable(),
                        builder: (context, _) {
                          final livePoint = pin == null
                              ? null
                              : mapPointAnimator.animations.containsKey(pin.user.id)
                              ? mapPointAnimator.getAnimation(pin.user.id).value
                              : LatLng(pin.latitude, pin.longitude);
                          final points = [
                            for (final entry in state.entries) LatLng(entry.latitude, entry.longitude),
                            if (livePoint != null) livePoint,
                          ];

                          return map.FlutterMap(
                            mapController: mapController,
                            options: map.MapOptions(
                              initialCenter: const LatLng(37.7749, -122.4194),
                              initialZoom: 13,
                              onMapReady: () {
                                _mapReady = true;
                                _fitToState(state);
                              },
                              onTap: (_, point) {
                                final entry = _entryNear(state.entries, point);
                                context.read<LocationHistoryBloc>().add(LocationHistoryPointSelected(entry));
                              },
                            ),
                            children: [
                              map.TileLayer(urlTemplate: _tiles, userAgentPackageName: 'ru.powerofpoint.gms_app'),
                              if (points.length >= 2)
                                map.PolylineLayer(
                                  polylines: [
                                    map.Polyline(
                                      points: points,
                                      color: AppColors.primary.withValues(alpha: 0.85),
                                      strokeWidth: 4,
                                      borderColor: Colors.white,
                                      borderStrokeWidth: 2,
                                    ),
                                  ],
                                ),
                              if (state.entries.isNotEmpty)
                                map.CircleLayer(
                                  circles: [
                                    for (final entry in _displayPoints(state.entries))
                                      map.CircleMarker(
                                        point: LatLng(entry.latitude, entry.longitude),
                                        radius: selected?.id == entry.id ? 7 : 5,
                                        color: selected?.id == entry.id ? AppColors.primary : Colors.white,
                                        borderStrokeWidth: 2,
                                        borderColor: AppColors.primary,
                                      ),
                                  ],
                                ),
                              AnimatedMarkerLayer(
                                markers: [
                                  if (selected != null)
                                    AnimatedMarker(
                                      key: ValueKey(selected.id),
                                      point: LatLng(selected.latitude, selected.longitude),
                                      width: 200,
                                      height: 200,
                                      alignment: Alignment.center,
                                      builder: (_, animation) => ScaleTransition(
                                        scale: animation,
                                        child: _HistoryPin(entry: selected),
                                      ),
                                    ),
                                ],
                              ),
                              if (pin != null && livePoint != null)
                                map.MarkerLayer(
                                  markers: [
                                    map.Marker(
                                      key: ValueKey(pin.user.id),
                                      point: livePoint,
                                      width: 56,
                                      height: 56,
                                      alignment: Alignment.topCenter,
                                      child: Center(child: FriendPin(friend: pin, selected: true)),
                                    ),
                                  ],
                                ),
                            ],
                          );
                        },
                      ),
                      if (state.isLoading)
                        const ColoredBox(
                          color: Color(0x66FFFFFF),
                          child: Center(child: CircularProgressIndicator()),
                        )
                      else if (state.error != null)
                        _StatusBanner(
                          label: state.error!,
                          actionLabel: S.of(context).retry,
                          onAction: () => context.read<LocationHistoryBloc>().add(LocationHistoryStarted()),
                        )
                      else if (state.entries.isEmpty && pin == null)
                        _StatusBanner(label: S.of(context).noLocationHistory),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

List<LocationLogEntry> _displayPoints(List<LocationLogEntry> entries) {
  const maxPoints = 250;
  if (entries.length <= maxPoints) return entries;
  final step = (entries.length / maxPoints).ceil();
  final sampled = <LocationLogEntry>[for (var i = 0; i < entries.length; i += step) entries[i]];
  if (sampled.last.id != entries.last.id) sampled.add(entries.last);
  return sampled;
}

bool _isDefaultLastHour(DateTime from, DateTime? to) {
  if (to != null) return false;
  final expected = DateTime.now().subtract(const Duration(hours: 1));
  return from.difference(expected).abs() < const Duration(minutes: 2);
}

String _formatRangeDateTime(DateTime value) => DateFormat.MMMd().add_Hm().format(value.toLocal());

String _rangeChipLabel(BuildContext context, DateTime from, DateTime? to) {
  final s = S.of(context);
  if (_isDefaultLastHour(from, to)) return s.locationHistoryLastHour;
  final fromLabel = _formatRangeDateTime(from);
  if (to == null) return s.locationHistoryUntilNow(fromLabel);
  return s.locationHistoryRangeLabel(fromLabel, _formatRangeDateTime(to));
}

class _HistoryRange {
  final DateTime from;
  final DateTime? to;

  const _HistoryRange({required this.from, this.to});
}

class _HistoryHeader extends StatelessWidget {
  final User friend;
  final DateTime from;
  final DateTime? to;
  final VoidCallback onRangeTap;

  const _HistoryHeader({
    required this.friend,
    required this.from,
    required this.to,
    required this.onRangeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(8, MediaQuery.paddingOf(context).top + 8, 12, 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.hairline)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close_rounded, size: 24, color: AppColors.primary),
          ),
          AppAvatar(initials: friend.initials, color: friend.avatarColor, size: 40, imageUrl: friend.avatarUrl),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  friend.displayName,
                  style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                InkWell(
                  onTap: onRangeTap,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            _rangeChipLabel(context, from, to),
                            style: GoogleFonts.inter(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w600),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 2),
                        const Icon(Icons.expand_more_rounded, size: 16, color: AppColors.primary),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryRangeSheet extends StatefulWidget {
  final DateTime initialFrom;
  final DateTime? initialTo;

  const _HistoryRangeSheet({required this.initialFrom, required this.initialTo});

  @override
  State<_HistoryRangeSheet> createState() => _HistoryRangeSheetState();
}

class _HistoryRangeSheetState extends State<_HistoryRangeSheet> {
  late DateTime _from = widget.initialFrom;
  late DateTime? _to = widget.initialTo;
  String? _error;

  DateTime get _now => DateTime.now();
  DateTime get _earliest => _now.subtract(const Duration(days: 7));

  Future<DateTime?> _pickDateTime({required DateTime initial, required DateTime firstDate, required DateTime lastDate}) async {
    final date = await showDatePicker(
      context: context,
      initialDate: initial.isBefore(firstDate)
          ? firstDate
          : initial.isAfter(lastDate)
          ? lastDate
          : initial,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    if (date == null || !mounted) return null;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (time == null || !mounted) return null;

    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }

  Future<void> _pickFrom() async {
    final lastDate = _to ?? _now;
    final picked = await _pickDateTime(
      initial: _from,
      firstDate: _earliest,
      lastDate: lastDate.isAfter(_now) ? _now : lastDate,
    );
    if (picked == null) return;
    setState(() {
      _from = picked;
      _error = null;
    });
  }

  Future<void> _pickTo() async {
    final picked = await _pickDateTime(
      initial: _to ?? _now,
      firstDate: _from.isBefore(_earliest) ? _earliest : _from,
      lastDate: _now,
    );
    if (picked == null) return;
    setState(() {
      _to = picked;
      _error = null;
    });
  }

  void _clearTo() {
    setState(() {
      _to = null;
      _error = null;
    });
  }

  void _apply() {
    final s = S.of(context);
    if (_from.isBefore(_earliest)) {
      setState(() => _error = s.locationHistoryInvalidRange);
      return;
    }
    if (_to != null && _from.isAfter(_to!)) {
      setState(() => _error = s.locationHistoryInvalidRange);
      return;
    }
    if (_to != null && _to!.isAfter(_now)) {
      setState(() => _error = s.locationHistoryInvalidRange);
      return;
    }
    Navigator.of(context).pop(_HistoryRange(from: _from, to: _to));
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final bottom = MediaQuery.paddingOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 12, 20, bottom + 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(color: AppColors.hairline, borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            s.locationHistoryRangeTitle,
            style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.text),
          ),
          const SizedBox(height: 16),
          _RangeField(
            label: s.locationHistoryFrom,
            value: _formatRangeDateTime(_from),
            onTap: _pickFrom,
          ),
          const SizedBox(height: 12),
          _RangeField(
            label: s.locationHistoryTo,
            value: _to == null ? s.locationHistoryToNow : _formatRangeDateTime(_to!),
            onTap: _pickTo,
            trailing: _to == null
                ? null
                : TextButton(onPressed: _clearTo, child: Text(s.locationHistoryClearTo)),
          ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(_error!, style: GoogleFonts.inter(fontSize: 13, color: Colors.red.shade700)),
          ],
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _apply,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(s.locationHistoryApply, style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

class _RangeField extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;
  final Widget? trailing;

  const _RangeField({
    required this.label,
    required this.value,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            child: Ink(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.canvas,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.hairline),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: GoogleFonts.inter(fontSize: 12, color: AppColors.muted)),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.text),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 4), trailing!],
      ],
    );
  }
}

class _HistoryPin extends StatelessWidget {
  final LocationLogEntry entry;

  const _HistoryPin({required this.entry});

  @override
  Widget build(BuildContext context) {
    final local = entry.recordedAt.toLocal();
    final time = DateFormat.MMMd().add_Hm().format(local);

    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: .end,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              color: Colors.white.withValues(alpha: 0.96),
              child: Column(
                children: [
                  Text(
                    time,
                    style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.text),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(formatRelativeTime(local), style: GoogleFonts.inter(fontSize: 10, color: AppColors.muted)),
                ],
              ),
            ),
          ),
        ),
        const Icon(Icons.location_on_rounded, size: 32, color: AppColors.primary),
        const SizedBox(height: 86),
      ],
    );
  }
}

class _StatusBanner extends StatelessWidget {
  final String label;
  final String? actionLabel;
  final VoidCallback? onAction;

  const _StatusBanner({required this.label, this.actionLabel, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 16,
      right: 16,
      bottom: MediaQuery.paddingOf(context).bottom + 16,
      child: Material(
        color: Colors.white,
        elevation: 6,
        shadowColor: Colors.black26,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
          child: Row(
            children: [
              Expanded(
                child: Text(label, style: GoogleFonts.inter(fontSize: 13, color: AppColors.text)),
              ),
              if (actionLabel != null && onAction != null) TextButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ),
        ),
      ),
    );
  }
}
