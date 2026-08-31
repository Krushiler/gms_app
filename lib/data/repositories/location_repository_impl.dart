import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:gms_app/config.dart';
import 'package:gms_app/data/api/gms_api.dart';
import 'package:gms_app/data/storage/auth_storage.dart';
import 'package:gms_app/di/di.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/repositories/location_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: LocationRepository)
class LocationRepositoryImpl implements LocationRepository {
  final GmsApi _gmsApi;
  final AuthStorage _authStorage;

  LocationRepositoryImpl(this._gmsApi, this._authStorage);

  @override
  Stream<Location> getLocationStream() => Geolocator.getPositionStream().map(
    (position) => Location(latitude: position.latitude, longitude: position.longitude),
  );

  @override
  Future<void> syncLocation(Location location) => _gmsApi.syncLocation(location);

  @override
  Future<void> startSyncingLocation() async {
    if (!kIsWeb && defaultTargetPlatform == .android) {
      final token = _authStorage.value;
      if (token == null || token.isEmpty) return;
      log('setupLocationWorker');
      await getIt<MethodChannel>().invokeMethod('setupLocationWorker', <String, dynamic>{
        'token': token,
        'baseUrl': Config.baseUrl,
      });
    }
  }
}
