part of '../schemas.dart';

@freezed
abstract class UsernameUpdate with _$UsernameUpdate {
  const factory UsernameUpdate({required String username}) = _UsernameUpdate;

  factory UsernameUpdate.fromJson(Map<String, dynamic> json) => _$UsernameUpdateFromJson(json);
}
