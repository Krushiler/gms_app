import 'package:collection/collection.dart';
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

@LazySingleton(as: FriendsRepository)
class FriendsRepositoryImpl implements FriendsRepository {
  final GmsApi _gmsApi;
  final WsApi _wsApi;
  final FriendsLocationsStorage _friendsLocationsStorage;

  FriendsRepositoryImpl(this._gmsApi, this._wsApi, this._friendsLocationsStorage);

  @override
  Future<List<FriendLocation>> getFriendLocations() => _friendsLocationsStorage.acquire(() async {
    final response = await _gmsApi.getFriendLocations();
    _friendsLocationsStorage.write(response);
    return response;
  });

  @override
  Future<FriendLocation> getFriendLocation(int userId) => _friendsLocationsStorage.acquire(() async {
    final location = await _gmsApi.getFriendLocation(userId);
    _updateFriendLocation(location);
    return location;
  });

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
  Future<List<LocationLogEntry>> getFriendLocationLog(
    int userId, {
    DateTime? from,
    DateTime? to,
  }) async {
    return _gmsApi.getFriendLocationLog(
      userId,
      from: from?.toIso8601String(),
      to: to?.toIso8601String(),
    );
  }

  @override
  Stream<void> updateFriendsLocations() => _wsApi.watchEvents<FriendLocationUpdatedEvent>().map((event) async {
    try {
      var currentLocation = _getFriendCachedLocation(event.userId);
      if (currentLocation != null) {
        currentLocation = currentLocation.copyWith(latitude: event.latitude, longitude: event.longitude);
        _updateFriendLocation(currentLocation);
      } else {
        await _gmsApi.getFriendLocation(event.userId);
      }
    } catch (e, stackTrace) {
      debugPrintStack(label: 'updateFriendsLocations error: $e', stackTrace: stackTrace);
    }
  });

  void _updateFriendLocation(FriendLocation location) {
    final currentLocation = _friendsLocationsStorage.value.firstWhereOrNull(
      (location) => location.user.id == location.user.id,
    );

    if (currentLocation != null) {
      _friendsLocationsStorage.write(
        _friendsLocationsStorage.value
            .map((location) => location.user.id == currentLocation.user.id ? currentLocation : location)
            .toList(),
      );
    } else {
      _friendsLocationsStorage.write([..._friendsLocationsStorage.value, location]);
    }
  }

  FriendLocation? _getFriendCachedLocation(int userId) {
    return _friendsLocationsStorage.value.firstWhereOrNull((location) => location.user.id == userId);
  }
}
