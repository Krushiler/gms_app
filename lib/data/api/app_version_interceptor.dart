import 'package:dio/dio.dart';
import 'package:gms_app/data/storage/is_app_outdated_storage.dart';

class AppVersionInterceptor extends Interceptor {
  AppVersionInterceptor({
    required this.buildNumber,
    required this.isAppOutdatedStorage,
  });

  static const buildHeader = 'X-App-Build';
  static const outdatedHeader = 'X-App-Outdated';

  final int buildNumber;
  final IsAppOutdatedStorage isAppOutdatedStorage;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers[buildHeader] = buildNumber.toString();
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _markOutdatedIfNeeded(response.headers);
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _markOutdatedIfNeeded(err.response?.headers);
    handler.next(err);
  }

  void _markOutdatedIfNeeded(Headers? headers) {
    if (headers?.value(outdatedHeader)?.toLowerCase() == 'true') {
      isAppOutdatedStorage.write(true);
    }
  }
}
