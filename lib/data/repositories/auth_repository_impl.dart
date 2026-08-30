import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:gms_app/data/api/gms_api.dart';
import 'package:gms_app/data/api/schemas.dart';
import 'package:gms_app/data/storage/auth_storage.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final GmsApi _gmsApi;
  final AuthStorage _authStorage;

  AuthRepositoryImpl(this._gmsApi, this._authStorage);

  @override
  Future<void> login(String login, String password) async {
    final response = await _gmsApi.login(LoginRequest(login: login, password: password));
    await _authStorage.write(response.accessToken);
  }

  @override
  Future<void> logout() async {
    await _authStorage.clear();
  }

  @override
  Future<User> getMe() => _gmsApi.getMe();

  @override
  Future<User> updateUsername(String username) {
    return _gmsApi.updateUsername(UsernameUpdate(username: username));
  }

  @override
  Future<User> updateAvatar(Uint8List data, {String? mimeType}) async {
    final resolvedMime = mimeType ?? 'image/jpeg';
    final file = MultipartFile.fromBytes(
      data,
      filename: 'avatar${_extensionFor(resolvedMime)}',
      contentType: DioMediaType.parse(resolvedMime),
    );
    return _gmsApi.updateAvatar(file);
  }

  String _extensionFor(String mimeType) {
    return switch (mimeType.toLowerCase()) {
      'image/png' => '.png',
      'image/webp' => '.webp',
      'image/gif' => '.gif',
      'image/jpg' || 'image/jpeg' => '.jpg',
      _ => '.jpg',
    };
  }

  @override
  Future<void> sendFcmToken() async {
    final token = await FirebaseMessaging.instance.getToken();
    if (token == null) return;
    await _gmsApi.sendFcmToken(SendTokenRequest(token: token));
  }

  @override
  Stream<bool> get isAuthenticatedStream => _authStorage.stream.map((value) => value != null);

  @override
  bool get isAuthenticated => _authStorage.value != null;
}
