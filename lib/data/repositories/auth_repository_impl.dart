import 'package:gms_app/data/api/gms_api.dart';
import 'package:gms_app/data/api/schemas.dart';
import 'package:gms_app/data/storage/auth_storage.dart';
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
}
