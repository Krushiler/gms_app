import 'package:gms_app/domain/models.dart';

abstract interface class FriendsRepository {
  Future<List<FriendLocation>> getFriendLocations();

  Future<List<User>> getFriends();

  Future<List<User>> getIncomingFriends();

  Future<List<User>> getOutgoingFriends();
}
