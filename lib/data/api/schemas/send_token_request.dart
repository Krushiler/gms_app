part of '../schemas.dart';

@freezed
abstract class SendTokenRequest with _$SendTokenRequest {
  const factory SendTokenRequest({
    required String token,
  }) = _SendTokenRequest;

  factory SendTokenRequest.fromJson(Map<String, dynamic> json) => _$SendTokenRequestFromJson(json);
}