part of '../models.dart';

@freezed
abstract class Friendship with _$Friendship {
  const factory Friendship({
    required String status,
    required int requestedByUserId,
    required User friend,
  }) = _Friendship;

  factory Friendship.fromJson(Map<String, dynamic> json) => _$FriendshipFromJson(json);
}
