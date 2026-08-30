import 'dart:typed_data';

import 'package:gms_app/domain/models.dart';

abstract interface class AuthRepository {
  Future<void> login(String login, String password);

  Future<void> logout();

  Future<User> getMe();

  Future<User> updateUsername(String username);

  Future<User> updateAvatar(Uint8List data, {String? mimeType});

  Future<void> sendFcmToken();

  Stream<bool> get isAuthenticatedStream;

  bool get isAuthenticated;
}
