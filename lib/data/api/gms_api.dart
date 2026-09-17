import 'package:dio/dio.dart';
import 'package:gms_app/data/api/schemas.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/models/location_log_entry.dart';
import 'package:retrofit/retrofit.dart';

part 'gms_api.g.dart';

@RestApi()
abstract interface class GmsApi {
  factory GmsApi.create(Dio dio) => _GmsApi(dio);

  @POST('/login')
  Future<LoginResponse> login(@Body() LoginRequest request);

  @GET('/users/me')
  Future<User> getMe();

  @PATCH('/users/me')
  Future<User> updateUsername(@Body() UsernameUpdate request);

  @PUT('/users/me/avatar')
  @MultiPart()
  Future<User> updateAvatar(@Part(name: 'file') MultipartFile file);

  @POST('/users/location')
  Future<void> syncLocation(@Body() Location request);

  @GET('/users/friends/locations')
  Future<List<FriendLocation>> getFriendLocations();

  @GET('/users/friends/locations/{userId}')
  Future<FriendLocation> getFriendLocation(@Path('userId') int userId);

  @GET('/users/friends/locations/{userId}/log')
  Future<List<LocationLogEntry>> getFriendLocationLog(
    @Path('userId') int userId, {
    @Query('from') String? from,
    @Query('to') String? to,
  });

  @GET('/users/friends')
  Future<List<User>> getFriends();

  @GET('/users/friends/incoming')
  Future<List<Friendship>> getIncomingFriendRequests();

  @GET('/users/friends/outgoing')
  Future<List<Friendship>> getOutgoingFriendRequests();

  @POST('/users/friend-request')
  Future<Friendship> sendFriendRequest(@Body() FriendRequestCreate request);

  @POST('/users/{userId}/accept-friend')
  Future<Friendship> acceptFriendRequest(@Path('userId') int userId);

  @POST('/users/{userId}/reject-friend')
  Future<void> rejectFriendRequest(@Path('userId') int userId);

  @POST('/users/{userId}/cancel-friend-request')
  Future<void> cancelFriendRequest(@Path('userId') int userId);

  @POST('/users/{userId}/share-location')
  Future<void> shareLocation(@Path('userId') int userId);

  @POST('/users/{userId}/unshare-location')
  Future<void> unshareLocation(@Path('userId') int userId);

  @GET('/users/{userId}/messages')
  Future<List<ChatMessage>> getMessages(
    @Path('userId') int userId, {
    @Query('before_id') int? beforeId,
    @Query('limit') int? limit,
  });

  @GET('/users/messages/{messageId}')
  Future<ChatMessage> getMessage(@Path('messageId') int messageId);

  @POST('/users/{userId}/messages')
  Future<ChatMessage> sendMessage(
    @Path('userId') int userId,
    @Body() ChatMessageCreate request,
  );

  @PUT('/users/me/fcm-token')
  Future<void> sendFcmToken(@Body() SendTokenRequest request);
}
