part of '../models.dart';

@freezed
abstract class User with _$User {
  const factory User({
    required int id,
    @Default('') String login,
    @Default('') String username,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}