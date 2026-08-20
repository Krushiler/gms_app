import 'dart:convert';

import 'package:gms_app/config.dart';
import 'package:injectable/injectable.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

@singleton
class WsClient {
  final Map<String, WebSocketChannel> _channels = {};

  WsClient();

  WebSocketChannel _getChannel(String route) {
    return _channels[route] ??= WebSocketChannel.connect(Uri.parse('${Config.wsBaseUrl}$route'));
  }

  WebSocketChannel connect(String route) {
    return _getChannel(route);
  }

  void send(String route, Map<String, dynamic> message) {
    _getChannel(route).sink.add(jsonEncode(message));
  }

  void close(String route) {
    _getChannel(route).sink.close(1000, 'User closed the connection');
    _channels.remove(route);
  }
}
