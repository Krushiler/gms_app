import 'package:auto_route/auto_route.dart';
import 'package:gms_app/data/storage/auth_storage.dart';
import 'package:gms_app/presentation/navigation/app_router.gr.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthGuard extends AutoRouteGuard {
  final AuthStorage _authStorage;

  AuthGuard(this._authStorage);

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (_authStorage.value == null) {
      router.replaceAll([const AuthRoute()]);
    } else {
      resolver.next();
    }
  }
}
