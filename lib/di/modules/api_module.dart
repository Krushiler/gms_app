import 'package:dio/dio.dart';
import 'package:gms_app/data/api/dio_factory.dart';
import 'package:gms_app/data/api/gms_api.dart';
import 'package:gms_app/data/storage/auth_storage.dart';
import 'package:injectable/injectable.dart';

@module
abstract class ApiModule {
  @singleton
  Dio dio(AuthStorage authStorage) => DioFactory.createDio(authStorage);

  @singleton
  GmsApi gmsApi(Dio dio) => GmsApi.create(dio);
}
