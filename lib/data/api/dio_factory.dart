import 'package:dio/dio.dart';
import 'package:gms_app/config.dart';
import 'package:gms_app/data/storage/auth_storage.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioFactory {
  static Dio createDio(AuthStorage authStorage) {
    final dio = Dio(BaseOptions(baseUrl: Config.baseUrl));
    dio.interceptors.addAll([
      PrettyDioLogger(requestHeader: true, requestBody: true, responseHeader: true, responseBody: true),
    ]);
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          options.headers["Access-Control-Allow-Origin"] = "*";
          options.headers["Access-Control-Allow-Methods"] = "*";
          options.headers["Access-Control-Allow-Headers"] = "*";
          options.headers["Access-Control-Allow-Credentials"] = "true";
          final token = await authStorage.read();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (error, handler) async {
          if (error.response?.statusCode == 401) {
            await authStorage.clear();
          }
          return handler.next(error);
        },
      ),
    );
    return dio;
  }
}
