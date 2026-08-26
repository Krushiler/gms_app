import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

@module
abstract class PlatformModule {
  @injectable
  MethodChannel get platformChannel => MethodChannel('ru.powerofpoint.gms_app/platform');
}
