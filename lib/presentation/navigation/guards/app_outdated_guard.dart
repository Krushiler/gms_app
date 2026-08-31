import 'package:auto_route/auto_route.dart';
import 'package:gms_app/presentation/navigation/app_router.gr.dart';
import 'package:gms_app/presentation/navigation/navigation_state_updater.dart';
import 'package:injectable/injectable.dart';

@singleton
class AppOutdatedGuard extends AutoRouteGuard {
  final NavigationStateUpdater _navigationStateUpdater;

  AppOutdatedGuard(this._navigationStateUpdater);

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (_navigationStateUpdater.isAppOutdated) {
      router.replaceAll([const AppOutdatedRoute()]);
    } else {
      resolver.next();
    }
  }
}
