import 'package:gms_app/data/storage/base/secure_storage.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthStorage extends SecureStorage<String?> {
  AuthStorage({required super.secureStorage})
    : super(
        initialValue: null,
        fromJson: (json) => json['access_token'],
        key: 'auth_storage',
        toJson: (value) => {'access_token': value},
      );

  @PostConstruct(preResolve: true)
  Future<void> preInit() => init();
}
