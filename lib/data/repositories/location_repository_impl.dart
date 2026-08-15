import 'package:geolocator/geolocator.dart';
import 'package:gms_app/data/api/gms_api.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/repositories/location_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: LocationRepository)
class LocationRepositoryImpl implements LocationRepository {
  final GmsApi _gmsApi;

  LocationRepositoryImpl(this._gmsApi);

  @override
  Stream<Location> getLocationStream() => Geolocator.getPositionStream().map(
    (position) => Location(latitude: position.latitude, longitude: position.longitude),
  );

  @override
  Future<void> syncLocation(Location location) => _gmsApi.syncLocation(location);
}
