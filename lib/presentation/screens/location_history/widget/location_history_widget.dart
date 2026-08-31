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
                _HistoryHeader(friend: state.friend),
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

class _HistoryHeader extends StatelessWidget {
  final User friend;

  const _HistoryHeader({required this.friend});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(8, MediaQuery.paddingOf(context).top + 8, 20, 12),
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
                Text(
                  S.of(context).locationHistory,
                  style: GoogleFonts.inter(fontSize: 12, color: AppColors.muted),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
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
