import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:gms_app/domain/repositories/auth_repository.dart';
import 'package:gms_app/firebase_options.dart';
import 'package:injectable/injectable.dart';

@singleton
class NotificationsHandler {
  NotificationsHandler(this._authRepository);

  final AuthRepository _authRepository;

  static const _androidChannel = AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: 'Used for important push notifications.',
    importance: Importance.high,
  );

  final _localNotifications = FlutterLocalNotificationsPlugin();

  StreamSubscription<bool>? _authSubscription;
  StreamSubscription<String>? _tokenRefreshSubscription;
  StreamSubscription<RemoteMessage>? _foregroundMessageSubscription;

  @PostConstruct(preResolve: true)
  Future<void> setup() async {
    try {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

      if (!kIsWeb) {
        await _setupLocalNotifications();
        await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
          alert: true,
          badge: true,
          sound: true,
        );
      }

      await FirebaseMessaging.instance.requestPermission();

      _authSubscription = _authRepository.isAuthenticatedStream.listen((isAuthenticated) {
        if (isAuthenticated) {
          sendFcmToken();
        }
      });
      _tokenRefreshSubscription = FirebaseMessaging.instance.onTokenRefresh.listen((_) {
        if (_authRepository.isAuthenticated) {
          sendFcmToken();
        }
      });
      _foregroundMessageSubscription = FirebaseMessaging.onMessage.listen(showNotification);
    } catch (e, t) {
      debugPrintStack(label: e.toString(), stackTrace: t);
    }
  }

  Future<void> _setupLocalNotifications() async {
    const initializationSettings = InitializationSettings(
      android: AndroidInitializationSettings('ic_stat_notification'),
      iOS: DarwinInitializationSettings(),
    );

    await _localNotifications.initialize(settings: initializationSettings);

    await _localNotifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_androidChannel);
  }

  Future<void> sendFcmToken() async {
    await _authRepository.sendFcmToken();
  }

  @disposeMethod
  Future<void> dispose() async {
    await _authSubscription?.cancel();
    await _tokenRefreshSubscription?.cancel();
    await _foregroundMessageSubscription?.cancel();
  }

  Future<void> showNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null || kIsWeb) return;

    if (defaultTargetPlatform != TargetPlatform.android) return;

    await _localNotifications.show(
      id: notification.hashCode,
      title: notification.title,
      body: notification.body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _androidChannel.id,
          _androidChannel.name,
          channelDescription: _androidChannel.description,
          icon: 'ic_stat_notification',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
    );
  }
}
