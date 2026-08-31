import 'package:gms_app/data/app_info.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';

@module
abstract class AppModule {
  @preResolve
  Future<AppInfo> appInfo() async {
    final packageInfo = await PackageInfo.fromPlatform();
    return AppInfo(buildNumber: int.tryParse(packageInfo.buildNumber) ?? 0);
  }
}
