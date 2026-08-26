import 'package:freezed_annotation/freezed_annotation.dart';

part 'ws_schema.freezed.dart';
part 'ws_schema.g.dart';

@freezed
abstract class FriendLocationUpdatedEvent with _$FriendLocationUpdatedEvent {
  const factory FriendLocationUpdatedEvent({required int userId, required double latitude, required double longitude}) =
      _FriendLocationUpdatedEvent;

  factory FriendLocationUpdatedEvent.fromJson(Map<String, dynamic> json) => _$FriendLocationUpdatedEventFromJson(json);
}

@freezed
abstract class ChatMessageReceivedEvent with _$ChatMessageReceivedEvent {
  const factory ChatMessageReceivedEvent({required int messageId, required int userId, required DateTime createdAt}) =
      _ChatMessageReceivedEvent;

  factory ChatMessageReceivedEvent.fromJson(Map<String, dynamic> json) => _$ChatMessageReceivedEventFromJson(json);
}
