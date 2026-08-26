import 'package:gms_app/data/ws/events/ws_schema.dart';

class WsEventMapper {
  const WsEventMapper._();

  static dynamic map(dynamic event) {
    if (event is Map<String, dynamic>) {
      switch (event['type']) {
        case 'friend_location_update':
          return FriendLocationUpdatedEvent.fromJson(event['data']);
        case 'chat_message':
          return ChatMessageReceivedEvent.fromJson(event['data']);
        default:
          return event;
      }
    }
    return event;
  }
}
