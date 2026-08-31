import 'package:dio/dio.dart';
import 'package:gms_app/data/api/dio_factory.dart';
import 'package:gms_app/data/api/gms_api.dart';
import 'package:gms_app/data/app_info.dart';
import 'package:gms_app/data/storage/auth_storage.dart';
import 'package:gms_app/data/storage/is_app_outdated_storage.dart';
import 'package:injectable/injectable.dart';

@module
abstract class ApiModule {
  @singleton
  Dio dio(AuthStorage authStorage, IsAppOutdatedStorage isAppOutdatedStorage, AppInfo appInfo) =>
      DioFactory.createDio(
        authStorage: authStorage,
        isAppOutdatedStorage: isAppOutdatedStorage,
        buildNumber: appInfo.buildNumber,
      );

  @singleton
  GmsApi gmsApi(Dio dio) => GmsApi.create(dio);
}
