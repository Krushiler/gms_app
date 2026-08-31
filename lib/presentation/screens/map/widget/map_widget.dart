import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart' as map;
import 'package:geolocator/geolocator.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/generated/l10n.dart';
import 'package:gms_app/presentation/screens/location_history/location_history_screen.dart';
import 'package:gms_app/presentation/screens/map/bloc/bloc/map_bloc.dart';
import 'package:gms_app/presentation/screens/root/bloc/location_sync/location_sync_bloc.dart';
import 'package:gms_app/presentation/theme/app_colors.dart';
import 'package:gms_app/presentation/util/map_point_animator.dart';
import 'package:gms_app/presentation/util/user_style.dart';
import 'package:gms_app/presentation/widgets/app_avatar.dart';
import 'package:gms_app/presentation/widgets/friend_pin.dart';
import 'package:gms_app/presentation/widgets/location_permission_watcher.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:gms_app/config.dart' as app_config;

class MapWidget extends StatefulWidget {
  const MapWidget({super.key});

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> with WidgetsBindingObserver, TickerProviderStateMixin {
  final mapController = map.MapController();
  final searchController = TextEditingController();

  FriendLocation? selectedFriend;
  bool satellite = false;
  bool searchOpen = false;
  String searchText = '';

  static const _standardTiles = 'https://basemaps.cartocdn.com/rastertiles/voyager/{z}/{x}/{y}.png?key=${app_config.Config.mapKey}';
  static const _satelliteTiles =
      'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}?key=${app_config.Config.mapKey}';

  bool isGrantedAlways = false;

  late final mapPointAnimator = MapPointAnimator<int>(vsync: this);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    searchController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && isGrantedAlways) {
      context.read<LocationSyncBloc>().add(LocationSyncEvent.started());
    }
  }

  void _recenter() {
    final location = context.read<LocationSyncBloc>().state.location;
    if (location != null) {
      mapController.move(LatLng(location.latitude, location.longitude), 15);
    }
  }

  Future<void> _openFriendSheet(FriendLocation friend) async {
    if (selectedFriend?.user.id == friend.user.id) return;

    setState(() => selectedFriend = friend);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (sheetContext) {
        return BlocBuilder<LocationSyncBloc, LocationSyncState>(
          builder: (context, locationState) {
            return _FriendSheet(
              friend: friend,
              myLocation: locationState.location,
              onClose: () => Navigator.of(sheetContext).pop(),
            );
          },
        );
      },
    );
    if (mounted) setState(() => selectedFriend = null);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MapBloc, MapState>(
      listener: (context, state) {
        for (final friend in state.friendLocations) {
          mapPointAnimator.update(friend.user.id, LatLng(friend.latitude, friend.longitude));
        }
      },
      child: BlocBuilder<MapBloc, MapState>(
        builder: (context, state) {
          return LocationPermissionWatcher(
            onPermissionGrantedWhenInUse: () async {
              context.read<LocationSyncBloc>().add(LocationSyncEvent.syncRequested());
              final position = await Geolocator.getCurrentPosition();
              mapController.move(LatLng(position.latitude, position.longitude), 15);
            },
            onPermissionGrantedAlways: () {
              isGrantedAlways = true;
              context.read<LocationSyncBloc>().add(LocationSyncEvent.started());
            },
            child: Scaffold(
              body: Stack(
                children: [
                  AnimatedBuilder(
                    animation: mapPointAnimator.getMergedListenable(),
                    builder: (context, _) => map.FlutterMap(
                      mapController: mapController,
                      options: const map.MapOptions(initialCenter: LatLng(37.7749, -122.4194), initialZoom: 13),
                      children: [
                        map.TileLayer(
                          urlTemplate: satellite ? _satelliteTiles : _standardTiles,
                          userAgentPackageName: 'ru.powerofpoint.gms_app',
                        ),
                        BlocBuilder<LocationSyncBloc, LocationSyncState>(
                          builder: (context, locationState) {
                            final loc = locationState.location;
                            if (loc == null) return const SizedBox.shrink();
                            final point = LatLng(loc.latitude, loc.longitude);
                            return map.CircleLayer(
                              circles: [
                                map.CircleMarker(
                                  point: point,
                                  radius: 18,
                                  color: AppColors.primary.withValues(alpha: 0.18),
                                ),
                                map.CircleMarker(
                                  point: point,
                                  radius: 8,
                                  color: AppColors.primary,
                                  borderStrokeWidth: 3,
                                  borderColor: Colors.white,
                                ),
                              ],
                            );
                          },
                        ),
                        map.MarkerLayer(
                          markers: [
                            for (final friend in state.friendLocations)
                              map.Marker(
                                key: ValueKey(friend.user.id),
                                point: mapPointAnimator.getAnimation(friend.user.id).value,
                                width: 56,
                                height: 56,
                                alignment: Alignment.topCenter,
                                child: Center(
                                  child: GestureDetector(
                                    onTap: () => _openFriendSheet(friend),
                                    child: FriendPin(
                                      friend: friend,
                                      selected: selectedFriend?.user.id == friend.user.id,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        map.RichAttributionWidget(
                          alignment: map.AttributionAlignment.bottomLeft,
                          attributions: [
                            map.TextSourceAttribution(
                              S.of(context).openStreetMapContributors,
                              onTap: () => launchUrl(Uri.parse('https://openstreetmap.org/copyright')),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  _MapSearchOverlay(
                    controller: searchController,
                    searchText: searchText,
                    searchOpen: searchOpen,
                    friends: state.friendLocations,
                    onChanged: (value) => setState(() {
                      searchText = value;
                      searchOpen = true;
                    }),
                    onFocus: () => setState(() => searchOpen = true),
                    onClear: () => setState(() {
                      searchController.clear();
                      searchText = '';
                      searchOpen = false;
                    }),
                    onSelect: (friend) {
                      setState(() {
                        searchOpen = false;
                        searchText = '';
                        searchController.clear();
                      });
                      mapController.move(LatLng(friend.latitude, friend.longitude), 16);
                      _openFriendSheet(friend);
                    },
                  ),
                  Positioned(
                    right: 16,
                    top: MediaQuery.sizeOf(context).height * 0.38,
                    child: _MapControls(
                      satellite: satellite,
                      onZoomIn: () => mapController.move(mapController.camera.center, mapController.camera.zoom + 1),
                      onZoomOut: () => mapController.move(mapController.camera.center, mapController.camera.zoom - 1),
                      onToggleStyle: () => setState(() => satellite = !satellite),
                      onRecenter: _recenter,
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: MediaQuery.paddingOf(context).bottom + 88,
                    child: Center(child: _OnlinePill(count: state.friendLocations.length)),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _MapSearchOverlay extends StatelessWidget {
  final TextEditingController controller;
  final String searchText;
  final bool searchOpen;
  final List<FriendLocation> friends;
  final ValueChanged<String> onChanged;
  final VoidCallback onFocus;
  final VoidCallback onClear;
  final ValueChanged<FriendLocation> onSelect;

  const _MapSearchOverlay({
    required this.controller,
    required this.searchText,
    required this.searchOpen,
    required this.friends,
    required this.onChanged,
    required this.onFocus,
    required this.onClear,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final query = searchText.trim().toLowerCase();
    final filtered = query.isEmpty
        ? const <FriendLocation>[]
        : friends.where((f) => f.user.displayName.toLowerCase().contains(query)).toList();

    return Positioned(
      top: MediaQuery.paddingOf(context).top + 12,
      left: 16,
      right: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.96),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 24, offset: const Offset(0, 4)),
                  ],
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 48,
                      child: Row(
                        children: [
                          const SizedBox(width: 16),
                          const Icon(Icons.search_rounded, size: 20, color: AppColors.slate400),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: controller,
                              onChanged: onChanged,
                              onTap: onFocus,
                              decoration: InputDecoration(
                                hintText: S.of(context).searchFriends,
                                filled: false,
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                contentPadding: EdgeInsets.zero,
                              ),
                              style: GoogleFonts.inter(fontSize: 15, color: AppColors.text),
                            ),
                          ),
                          if (searchText.isNotEmpty)
                            IconButton(
                              onPressed: onClear,
                              icon: const Icon(Icons.close_rounded, size: 18, color: AppColors.slate400),
                            ),
                        ],
                      ),
                    ),
                    if (searchOpen && filtered.isNotEmpty)
                      Container(
                        decoration: const BoxDecoration(
                          border: Border(top: BorderSide(color: AppColors.hairline)),
                        ),
                        child: Column(
                          children: [
                            for (final friend in filtered)
                              InkWell(
                                onTap: () => onSelect(friend),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  child: Row(
                                    children: [
                                      AppAvatar(
                                        initials: friend.user.initials,
                                        color: friend.user.avatarColor,
                                        imageUrl: friend.user.avatarUrl,
                                        size: 36,
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        friend.user.displayName,
                                        style: GoogleFonts.dmSans(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.text,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          if (!searchOpen && friends.isNotEmpty) ...[
            const SizedBox(height: 10),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: friends.length,
                separatorBuilder: (_, _) => const SizedBox(width: 6),
                itemBuilder: (context, index) {
                  final friend = friends[index];
                  return GestureDetector(
                    onTap: () => onSelect(friend),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(5, 5, 10, 5),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.92),
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 10)],
                          ),
                          child: Row(
                            children: [
                              AppAvatar(
                                initials: friend.user.initials,
                                color: friend.user.avatarColor,
                                imageUrl: friend.user.avatarUrl,
                                size: 26,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                friend.user.displayName.split(RegExp(r'[\s._-]')).first,
                                style: GoogleFonts.dmSans(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.text,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MapControls extends StatelessWidget {
  final bool satellite;
  final VoidCallback onZoomIn;
  final VoidCallback onZoomOut;
  final VoidCallback onToggleStyle;
  final VoidCallback onRecenter;

  const _MapControls({
    required this.satellite,
    required this.onZoomIn,
    required this.onZoomOut,
    required this.onToggleStyle,
    required this.onRecenter,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _GlassGroup(
          children: [
            _ControlButton(icon: Icons.add_rounded, onTap: onZoomIn),
            const Divider(height: 1, color: AppColors.hairline),
            _ControlButton(icon: Icons.remove_rounded, onTap: onZoomOut),
          ],
        ),
        const SizedBox(height: 8),
        _GlassButton(icon: Icons.layers_rounded, onTap: onToggleStyle, dark: satellite),
        const SizedBox(height: 8),
        _GlassButton(icon: Icons.my_location_rounded, onTap: onRecenter, iconColor: AppColors.primary),
      ],
    );
  }
}

class _GlassGroup extends StatelessWidget {
  final List<Widget> children;

  const _GlassGroup({required this.children});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          width: 42,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.95),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 12)],
          ),
          child: Column(children: children),
        ),
      ),
    );
  }
}

class _GlassButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool dark;
  final Color? iconColor;

  const _GlassButton({required this.icon, required this.onTap, this.dark = false, this.iconColor});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Material(
          color: dark ? AppColors.text : Colors.white.withValues(alpha: 0.95),
          child: InkWell(
            onTap: onTap,
            child: SizedBox(
              width: 42,
              height: 42,
              child: Icon(icon, size: 18, color: dark ? Colors.white : iconColor ?? AppColors.text),
            ),
          ),
        ),
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ControlButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(width: 42, height: 42, child: Icon(icon, size: 18, color: AppColors.text)),
    );
  }
}

class _OnlinePill extends StatelessWidget {
  final int count;

  const _OnlinePill({required this.count});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            color: AppColors.text.withValues(alpha: 0.75),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(color: AppColors.online, shape: BoxShape.circle),
                ),
                const SizedBox(width: 8),
                Text(
                  S.of(context).friendsOnMap(count),
                  style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FriendSheet extends StatelessWidget {
  final FriendLocation friend;
  final Location? myLocation;
  final VoidCallback onClose;

  const _FriendSheet({required this.friend, required this.myLocation, required this.onClose});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final user = friend.user;
    String? distance;
    if (myLocation != null) {
      final meters = Geolocator.distanceBetween(
        myLocation!.latitude,
        myLocation!.longitude,
        friend.latitude,
        friend.longitude,
      );
      distance = formatDistanceMeters(meters);
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(24, 0, 24, MediaQuery.paddingOf(context).bottom + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute<void>(builder: (_) => LocationHistoryScreen(friend: user)));
                },
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.primarySoft,
                  visualDensity: VisualDensity.compact,
                ),
                icon: const Icon(Icons.route_rounded, size: 16, color: AppColors.primary),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: onClose,
                style: IconButton.styleFrom(backgroundColor: AppColors.hairline, visualDensity: VisualDensity.compact),
                icon: const Icon(Icons.close_rounded, size: 16, color: AppColors.muted),
              ),
            ],
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => LocationHistoryScreen(friend: user)));
            },
            child: Row(
              children: [
                AppAvatar(
                  initials: user.initials,
                  color: user.avatarColor,
                  imageUrl: user.avatarUrl,
                  size: 60,
                  live: true,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.displayName,
                        style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.text),
                      ),
                      const SizedBox(height: 4),
                    ],
                  ),
                ),
                if (distance != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: AppColors.primarySoft, borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      children: [
                        Text(
                          distance,
                          style: GoogleFonts.dmSans(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                        Text(s.away, style: GoogleFonts.inter(fontSize: 10, color: AppColors.muted)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.canvas, borderRadius: BorderRadius.circular(14)),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _CoordCell(label: s.latitude, value: '${friend.latitude.toStringAsFixed(4)}°'),
                    ),
                    Expanded(
                      child: _CoordCell(label: s.longitude, value: '${friend.longitude.toStringAsFixed(4)}°'),
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Divider(height: 1, color: AppColors.border),
                ),
                Row(
                  children: [
                    const Icon(Icons.schedule_rounded, size: 14, color: AppColors.slate400),
                    const SizedBox(width: 4),
                    Text(
                      formatRelativeTime(friend.updatedAt),
                      style: GoogleFonts.inter(fontSize: 12, color: AppColors.muted),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _SheetAction(
                  icon: Icons.navigation_rounded,
                  label: s.navigate,
                  background: AppColors.successSoft,
                  color: AppColors.online,
                  onTap: () {
                    launchUrl(
                      Uri.parse(
                        'https://www.google.com/maps/dir/?api=1&destination=${friend.latitude},${friend.longitude}',
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _SheetAction(
                  icon: Icons.route_rounded,
                  label: s.locationHistory,
                  background: AppColors.canvas,
                  color: AppColors.primary,
                  bordered: true,
                  onTap: () {
                    Navigator.of(
                      context,
                    ).push(MaterialPageRoute<void>(builder: (_) => LocationHistoryScreen(friend: user)));
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CoordCell extends StatelessWidget {
  final String label;
  final String value;

  const _CoordCell({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.slate400, letterSpacing: 0.5),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: GoogleFonts.dmMono(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.text),
        ),
      ],
    );
  }
}

class _SheetAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color background;
  final Color color;
  final bool bordered;
  final VoidCallback onTap;

  const _SheetAction({
    required this.icon,
    required this.label,
    required this.background,
    required this.color,
    required this.onTap,
    this.bordered = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: bordered ? const BorderSide(color: AppColors.border) : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            children: [
              Icon(icon, size: 20, color: color),
              const SizedBox(height: 6),
              Text(
                label,
                style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w600, color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
