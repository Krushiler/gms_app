import 'package:gms_app/data/api/gms_api.dart';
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
    return response.map((e) => FriendLocation.fromJson(e.toJson())).toList();
  }

  @override
  Future<List<User>> getFriends() async {
    final response = await _gmsApi.getFriends();
    return response;
  }

  @override
  Future<List<User>> getIncomingFriends() async {
    final response = await _gmsApi.getIncomingFriends();
    return response;
  }

  @override
  Future<List<User>> getOutgoingFriends() async {
    final response = await _gmsApi.getOutgoingFriends();
    return response;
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
