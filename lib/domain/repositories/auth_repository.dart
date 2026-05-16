abstract interface class AuthRepository {
  Future<void> login(String login, String password);

  Future<void> logout();
}
