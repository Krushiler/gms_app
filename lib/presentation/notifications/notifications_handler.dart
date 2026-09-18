import 'dart:async';
import 'dart:convert';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:gms_app/domain/repositories/auth_repository.dart';
import 'package:gms_app/firebase_options.dart';
import 'package:injectable/injectable.dart';
import 'package:url_launcher/url_launcher.dart';

@singleton
class NotificationsHandler {
  NotificationsHandler(this._authRepository);

  final AuthRepository _authRepository;

  static const _clickUrlExternalKey = 'click_url_external';
  static const _clickUrlKey = 'click_url';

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
  StreamSubscription<RemoteMessage>? _messageOpenedSubscription;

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
      _messageOpenedSubscription = FirebaseMessaging.onMessageOpenedApp.listen(_handleRemoteMessageOpen);

      final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
      if (initialMessage != null) {
        await _handleRemoteMessageOpen(initialMessage);
      }
    } catch (e, t) {
      debugPrintStack(label: e.toString(), stackTrace: t);
    }
  }

  Future<void> _setupLocalNotifications() async {
    const initializationSettings = InitializationSettings(
      android: AndroidInitializationSettings('ic_stat_notification'),
      iOS: DarwinInitializationSettings(),
    );

    await _localNotifications.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: _onLocalNotificationResponse,
    );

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
    await _messageOpenedSubscription?.cancel();
  }

  Future<void> showNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null || kIsWeb) return;

    if (defaultTargetPlatform != TargetPlatform.android) return;

    print('message.data: ${message.data}');

    await _localNotifications.show(
      id: notification.hashCode,
      title: notification.title,
      body: notification.body,
      payload: jsonEncode(message.data),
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

  void _onLocalNotificationResponse(NotificationResponse response) {
    unawaited(
      _launchClickUrl(jsonDecode(response.payload ?? '{}')[_clickUrlExternalKey], LaunchMode.externalApplication),
    );
    unawaited(_launchClickUrl(jsonDecode(response.payload ?? '{}')[_clickUrlKey], LaunchMode.platformDefault));
  }

  Future<void> _handleRemoteMessageOpen(RemoteMessage message) {
    return Future.wait([
      _launchClickUrl(message.data[_clickUrlExternalKey], LaunchMode.externalApplication),
      _launchClickUrl(message.data[_clickUrlKey], LaunchMode.platformDefault),
    ]);
  }

  Future<void> _launchClickUrl(String? clickUrl, [LaunchMode mode = LaunchMode.externalApplication]) async {
    if (clickUrl == null || clickUrl.isEmpty) return;

    final uri = Uri.tryParse(clickUrl);
    if (uri == null || !(uri.isScheme('http') || uri.isScheme('https'))) {
      debugPrint('Ignoring invalid notification click_url: $clickUrl');
      return;
    }

    try {
      await launchUrl(uri, mode: mode);
    } catch (e, t) {
      debugPrintStack(label: 'Failed to launch click_url: $e', stackTrace: t);
    }
  }
}
