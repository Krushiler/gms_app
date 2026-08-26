import 'package:gms_app/domain/models.dart';

abstract interface class LocationRepository {
  Future<void> syncLocation(Location location);

  Stream<Location> getLocationStream();

  Future<void> startSyncingLocation();
}
