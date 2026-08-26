import 'package:freezed_annotation/freezed_annotation.dart';

part 'ws_schema.freezed.dart';
part 'ws_schema.g.dart';

@freezed
abstract class FriendLocationUpdatedEvent with _$FriendLocationUpdatedEvent {
  const factory FriendLocationUpdatedEvent({required int userId, required double latitude, required double longitude}) =
      _FriendLocationUpdatedEvent;

  factory FriendLocationUpdatedEvent.fromJson(Map<String, dynamic> json) => _$FriendLocationUpdatedEventFromJson(json);
}
