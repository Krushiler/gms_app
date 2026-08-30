import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:gms_app/domain/repositories/auth_repository.dart';
import 'package:gms_app/firebase_options.dart';
import 'package:injectable/injectable.dart';

@singleton
class NotificationsHandler {
  final AuthRepository _authRepository;

  NotificationsHandler(this._authRepository);

  StreamSubscription? _authSubscription;

  @PostConstruct(preResolve: true)
  Future<void> setup() async {
    try {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
      _authSubscription = _authRepository.isAuthenticatedStream.listen((isAuthenticated) {
        if (isAuthenticated) {
          sendFcmToken();
        }
      });
      FirebaseMessaging.instance.onTokenRefresh.listen((token) {
        if (_authRepository.isAuthenticated) {
          sendFcmToken();
        }
      });
      FirebaseMessaging.onMessage.listen(showNotification);
    } catch (e, t) {
      debugPrintStack(label: e.toString(), stackTrace: t);
    }
  }

  Future<void> sendFcmToken() async {
    await _authRepository.sendFcmToken();
  }

  @disposeMethod
  Future<void> dispose() async {
    await _authSubscription?.cancel();
  }

  Future<void> showNotification(RemoteMessage message) async {
    debugPrint('showNotification: ${message.notification?.title}');
  }
}
