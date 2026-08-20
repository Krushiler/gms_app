part of '../models.dart';

@freezed
abstract class User with _$User {
  const factory User({
    required int id,
    @Default('') String login,
    @Default('') String username,
    @Default(false) bool locationShared,
    String? avatarUrl,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}