import 'package:dio/dio.dart';
import 'package:gms_app/data/storage/is_app_outdated_storage.dart';

class AppVersionInterceptor extends Interceptor {
  AppVersionInterceptor({
    required this.buildNumber,
    required this.isAppOutdatedStorage,
  });

  static const buildHeader = 'X-App-Build';

  final int buildNumber;
  final IsAppOutdatedStorage isAppOutdatedStorage;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers[buildHeader] = buildNumber.toString();
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 426) {
      final data = err.response?.data;
      if (data is Map) {
        final minBuild = data['min_build'];
        if (minBuild is num && minBuild.toInt() > buildNumber) {
          isAppOutdatedStorage.write(true);
        }
      } else {
        isAppOutdatedStorage.write(true);
      }
    }
    handler.next(err);
  }
}
