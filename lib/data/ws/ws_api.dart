import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:gms_app/data/ws/ws_client.dart';
import 'package:gms_app/data/storage/auth_storage.dart';
import 'package:gms_app/data/ws/ws_event_mapper.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';

@singleton
class WsApi {
  final WsClient _wsClient;
  final AuthStorage _authStorage;

  WsApi(this._wsClient, this._authStorage);

  String get wsPath => '/ws?token=${_authStorage.value}';

  final PublishSubject<dynamic> _eventSubject = PublishSubject<dynamic>();

  StreamSubscription<dynamic>? _subscription;
  StreamSubscription<dynamic>? _authSubscription;

  @PostConstruct()
  void init() => connect();

  Future<void> connect() async {
    var iteration = 0;
    _authSubscription = _authStorage.stream.listen((auth) async {
      iteration++;
      final currentIteration = iteration;
      if (auth == null) {
        _wsClient.close(wsPath);
        return;
      }
      while (currentIteration == iteration) {
        final channel = _wsClient.connect(wsPath);
        await channel.ready;
        _subscription = channel.stream.listen((event) {
          log('WS API: $event');
          try {
            final mappedEvent = WsEventMapper.map(jsonDecode(event));
            _eventSubject.add(mappedEvent);
          } catch (e) {
            log('WS API: $e');
          }
        });
        await channel.sink.done;
      }
    });
  }

  Stream<T> watchEvents<T>() => _eventSubject.stream.where((event) => event is T).cast<T>();

  Future<void> disconnect() async {
    _subscription?.cancel();
    _authSubscription?.cancel();
    _wsClient.close(wsPath);
  }
}
