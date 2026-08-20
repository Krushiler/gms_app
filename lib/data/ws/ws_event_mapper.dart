class WsEventMapper {
  const WsEventMapper._();

  static dynamic map(dynamic event) {
    if (event is Map<String, dynamic>) {
      switch (event['type']) {
        case 'friends_locations_update':
          // return FriendsLocationsUpdateEvent.fromJson(event['data']);
        default:
          return event;
      }
    }
    return event;
  }
}
