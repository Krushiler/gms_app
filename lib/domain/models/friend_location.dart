part of '../models.dart';

@freezed
abstract class FriendLocation with _$FriendLocation {
  const factory FriendLocation({
    required User user,
    required double latitude,
    required double longitude,
    required DateTime updatedAt,
  }) = _FriendLocation;

  factory FriendLocation.fromJson(Map<String, dynamic> json) => _$FriendLocationFromJson(json);
}
