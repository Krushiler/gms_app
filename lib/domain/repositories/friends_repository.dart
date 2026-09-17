import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/models/location_log_entry.dart';

abstract interface class FriendsRepository {
  Future<List<FriendLocation>> getFriendLocations();

  Future<FriendLocation> getFriendLocation(int userId);

  Stream<List<FriendLocation>> watchFriendsLocations();

  Stream<void> updateFriendsLocations();

  Future<List<User>> getFriends();

  Future<List<User>> getIncomingFriends();

  Future<List<User>> getOutgoingFriends();

  Future<void> sendFriendRequest(String friendLogin);

  Future<void> acceptFriendRequest(int userId);

  Future<void> rejectFriendRequest(int userId);

  Future<void> cancelFriendRequest(int userId);

  Future<void> shareLocation(int userId);

  Future<void> unshareLocation(int userId);

  Future<List<LocationLogEntry>> getFriendLocationLog(
    int userId, {
    DateTime? from,
    DateTime? to,
  });
}
