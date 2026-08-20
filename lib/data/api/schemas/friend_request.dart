part of '../schemas.dart';

@freezed
abstract class FriendRequestCreate with _$FriendRequestCreate {
  const factory FriendRequestCreate({required String friendLogin}) = _FriendRequestCreate;

  factory FriendRequestCreate.fromJson(Map<String, dynamic> json) => _$FriendRequestCreateFromJson(json);
}
