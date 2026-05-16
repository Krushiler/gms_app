import 'package:gms_app/data/storage/secure_storage.dart';

class AuthStorage extends SecureStorage<String?> {
  AuthStorage({required super.secureStorage})
    : super(
        initialValue: null,
        fromJson: (json) => json['access_token'],
        key: 'auth_storage',
        toJson: (value) => {'access_token': value},
      );
}
