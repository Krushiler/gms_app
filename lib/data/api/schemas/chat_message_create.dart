part of '../schemas.dart';

@freezed
abstract class ChatMessageCreate with _$ChatMessageCreate {
  const factory ChatMessageCreate({required String body}) = _ChatMessageCreate;

  factory ChatMessageCreate.fromJson(Map<String, dynamic> json) => _$ChatMessageCreateFromJson(json);
}
