import 'package:gms_app/data/api/gms_api.dart';
import 'package:gms_app/data/api/schemas.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/repositories/friends_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: FriendsRepository)
class FriendsRepositoryImpl implements FriendsRepository {
  final GmsApi _gmsApi;

  FriendsRepositoryImpl(this._gmsApi);

  @override
  Future<List<FriendLocation>> getFriendLocations() async {
    final response = await _gmsApi.getFriendLocations();
    return response;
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
  Stream<List<FriendLocation>> getFriendLocationsStream() async* {
    try {
      while (true) {
        final friendLocations = await getFriendLocations();
        yield friendLocations;
        await Future.delayed(const Duration(seconds: 5));
      }
    } catch (e) {
      print(e);
    }
  }
}
