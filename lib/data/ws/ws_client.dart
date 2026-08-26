import 'dart:convert';

import 'package:gms_app/config.dart';
import 'package:injectable/injectable.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

@singleton
class WsClient {
  final Map<String, WebSocketChannel> _channels = {};

  WsClient();

  WebSocketChannel connect(String route) {
    final existing = _channels.remove(route);
    if (existing != null) {
      existing.sink.close();
    }
    final channel = WebSocketChannel.connect(Uri.parse('${Config.wsBaseUrl}$route'));
    _channels[route] = channel;
    return channel;
  }

  void send(String route, Map<String, dynamic> message) {
    final channel = _channels[route];
    if (channel == null) {
      throw StateError('WebSocket is not connected for route: $route');
    }
    channel.sink.add(jsonEncode(message));
  }

  void close(String route) {
    final channel = _channels.remove(route);
    channel?.sink.close(1000, 'User closed the connection');
  }
}
