class Config {
  static const String baseUrl = String.fromEnvironment('BASE_URL');
  static const String wsBaseUrl = String.fromEnvironment('WS_BASE_URL');
  static const String downloadUrl = String.fromEnvironment('DOWNLOAD_URL', defaultValue: '');
  static const String mapKey = String.fromEnvironment('MAP_KEY', defaultValue: '');
}
