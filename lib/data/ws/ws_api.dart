import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:gms_app/data/storage/auth_storage.dart';
import 'package:gms_app/data/ws/ws_client.dart';
import 'package:gms_app/data/ws/ws_event_mapper.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';

@singleton
class WsApi {
  final WsClient _wsClient;
  final AuthStorage _authStorage;

  WsApi(this._wsClient, this._authStorage);

  String _pathForToken(String token) => '/ws?token=$token';

  final PublishSubject<dynamic> _eventSubject = PublishSubject<dynamic>();

  StreamSubscription<dynamic>? _subscription;
  StreamSubscription<dynamic>? _authSubscription;
  String? _activePath;

  static const _initialReconnectDelay = Duration(seconds: 1);
  static const _maxReconnectDelay = Duration(seconds: 30);

  @PostConstruct()
  void init() => connect();

  Future<void> connect() async {
    await _authSubscription?.cancel();
    var iteration = 0;
    _authSubscription = _authStorage.stream.listen((auth) async {
      iteration++;
      final currentIteration = iteration;
      await _tearDownSocket();

      if (auth == null) {
        return;
      }

      var delay = _initialReconnectDelay;
      while (currentIteration == iteration && _authStorage.value != null) {
        final token = _authStorage.value;
        if (token == null) break;

        final path = _pathForToken(token);
        try {
          final channel = _wsClient.connect(path);
          _activePath = path;
          await channel.ready;

          delay = _initialReconnectDelay;
          log('WS API: connected');

          final done = Completer<void>();
          await _subscription?.cancel();
          _subscription = channel.stream.listen(
            (event) {
              log('WS API: $event');
              try {
                final mappedEvent = WsEventMapper.map(jsonDecode(event as String));
                _eventSubject.add(mappedEvent);
              } catch (e) {
                log('WS API: $e');
              }
            },
            onError: (Object error, StackTrace stackTrace) {
              log('WS API: stream error: $error', stackTrace: stackTrace);
              if (!done.isCompleted) done.complete();
            },
            onDone: () {
              log('WS API: stream closed');
              if (!done.isCompleted) done.complete();
            },
            cancelOnError: false,
          );

          await Future.any([done.future, channel.sink.done]);
        } catch (e, stackTrace) {
          log('WS API: connection failed: $e', stackTrace: stackTrace);
        }

        await _tearDownSocket();

        if (currentIteration != iteration || _authStorage.value == null) {
          break;
        }

        log('WS API: reconnecting in ${delay.inSeconds}s');
        await Future<void>.delayed(delay);
        final nextSeconds = (delay.inSeconds * 2).clamp(1, _maxReconnectDelay.inSeconds);
        delay = Duration(seconds: nextSeconds);
      }
    });
  }

  Future<void> _tearDownSocket() async {
    await _subscription?.cancel();
    _subscription = null;
    final path = _activePath;
    _activePath = null;
    if (path != null) {
      _wsClient.close(path);
    }
  }

  Stream<T> watchEvents<T>() => _eventSubject.stream.where((event) => event is T).cast<T>();

  Future<void> disconnect() async {
    await _authSubscription?.cancel();
    _authSubscription = null;
    await _tearDownSocket();
  }
}
