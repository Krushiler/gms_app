import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:gms_app/presentation/screens/map/bloc/bloc/map_bloc.dart';
import 'package:flutter_map/flutter_map.dart' as map;
import 'package:gms_app/presentation/screens/root/bloc/location_sync/location_sync_bloc.dart';
import 'package:latlong2/latlong.dart';
import 'package:gms_app/presentation/widgets/location_permission_watcher.dart';
import 'package:url_launcher/url_launcher.dart';

class MapWidget extends StatefulWidget {
  const MapWidget({super.key});

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> {
  final mapController = map.MapController();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapBloc, MapState>(
      builder: (context, state) => LocationPermissionWatcher(
        onPermissionGrantedWhenInUse: () async {
          context.read<LocationSyncBloc>().add(LocationSyncEvent.syncRequested());
          final position = await Geolocator.getCurrentPosition();
          mapController.move(LatLng(position.latitude, position.longitude), 15);
        },
        onPermissionGrantedAlways: () {},
        child: Scaffold(
          body: map.FlutterMap(
            mapController: mapController,
            children: [
              map.TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'ru.powerofpoint.gms_app',
              ),
              map.RichAttributionWidget(
                attributions: [
                  map.TextSourceAttribution(
                    'OpenStreetMap contributors',
                    onTap: () => launchUrl(Uri.parse('https://openstreetmap.org/copyright')), // (external)
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
