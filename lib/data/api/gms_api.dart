import 'package:dio/dio.dart';
import 'package:gms_app/data/api/schemas.dart';
import 'package:gms_app/domain/models.dart';
import 'package:retrofit/retrofit.dart';

part 'gms_api.g.dart';

@RestApi()
abstract interface class GmsApi {
  factory GmsApi.create(Dio dio) => _GmsApi(dio);

  @POST('/login')
  Future<LoginResponse> login(@Body() LoginRequest request);

  @POST('/users/location')
  Future<void> syncLocation(@Body() Location request);

  @GET('/users/friends/locations')
  Future<List<FriendLocation>> getFriendLocations();

  @GET('/users/friends')
  Future<List<User>> getFriends();

  @GET('/users/friends/incoming')
  Future<List<User>> getIncomingFriends();

  @GET('/users/friends/outgoing')
  Future<List<User>> getOutgoingFriends();
}
