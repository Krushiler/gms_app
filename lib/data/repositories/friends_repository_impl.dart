import 'package:flutter/foundation.dart';
import 'package:gms_app/data/api/gms_api.dart';
import 'package:gms_app/data/api/schemas.dart';
import 'package:gms_app/data/storage/friends_locations_storage.dart';
import 'package:gms_app/data/ws/events/ws_schema.dart';
import 'package:gms_app/data/ws/ws_api.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/models/location_log_entry.dart';
import 'package:gms_app/domain/repositories/friends_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:collection/collection.dart';

@LazySingleton(as: FriendsRepository)
class FriendsRepositoryImpl implements FriendsRepository {
  final GmsApi _gmsApi;
  final WsApi _wsApi;
  final FriendsLocationsStorage _friendsLocationsStorage;

  FriendsRepositoryImpl(this._gmsApi, this._wsApi, this._friendsLocationsStorage);

  @override
  Future<List<FriendLocation>> getFriendLocations() async {
    final response = await _gmsApi.getFriendLocations();
    return response;
  }

  @override
  Future<FriendLocation> getFriendLocation(int userId) {
    return _gmsApi.getFriendLocation(userId);
  }

  @override
  Future<List<User>> getFriends() async {
    return _gmsApi.getFriends();
  }

  @override
  Future<List<User>> getIncomingFriends() async {
    final response = await _gmsApi.getIncomingFriendRequests();
    return response.map((friendship) => friendship.friend).toList();
  }

  @override
  Future<List<User>> getOutgoingFriends() async {
    final response = await _gmsApi.getOutgoingFriendRequests();
    return response.map((friendship) => friendship.friend).toList();
  }

  @override
  Future<void> sendFriendRequest(String friendLogin) async {
    await _gmsApi.sendFriendRequest(FriendRequestCreate(friendLogin: friendLogin.trim()));
  }

  @override
  Future<void> acceptFriendRequest(int userId) async {
    await _gmsApi.acceptFriendRequest(userId);
  }

  @override
  Future<void> rejectFriendRequest(int userId) async {
    await _gmsApi.rejectFriendRequest(userId);
  }

  @override
  Future<void> cancelFriendRequest(int userId) async {
    await _gmsApi.cancelFriendRequest(userId);
  }

  @override
  Future<void> shareLocation(int userId) async {
    await _gmsApi.shareLocation(userId);
  }

  @override
  Future<void> unshareLocation(int userId) async {
    await _gmsApi.unshareLocation(userId);
  }

  @override
  Stream<List<FriendLocation>> watchFriendsLocations() => _friendsLocationsStorage.stream;

  @override
  Future<List<LocationLogEntry>> getFriendLocationLog(int userId) async {
    return _gmsApi.getFriendLocationLog(userId);
  }

  @override
  Stream<void> updateFriendsLocations() => _wsApi.watchEvents<FriendLocationUpdatedEvent>().map((event) async {
    print('updateFriendsLocations: $event');
    try {
      var currentLocation = _friendsLocationsStorage.value.firstWhereOrNull(
        (location) => location.user.id == event.userId,
      );

      if (currentLocation != null) {
        currentLocation = currentLocation.copyWith(latitude: event.latitude, longitude: event.longitude);

        _friendsLocationsStorage.write(
          _friendsLocationsStorage.value
              .map((location) => location.user.id == currentLocation!.user.id ? currentLocation : location)
              .toList(),
        );

        print('currentLocation: $currentLocation');
        print('friendsLocationsStorage: ${_friendsLocationsStorage.value}');
      } else {
        final response = await _gmsApi.getFriendLocation(event.userId);
        _friendsLocationsStorage.write([..._friendsLocationsStorage.value, response]);
      }
    } catch (e, stackTrace) {
      debugPrintStack(label: 'updateFriendsLocations error: $e', stackTrace: stackTrace);
    }
  });
}
