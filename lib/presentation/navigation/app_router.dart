import 'package:auto_route/auto_route.dart';
import 'package:gms_app/data/storage/auth_storage.dart';
import 'package:gms_app/presentation/navigation/app_router.gr.dart';
import 'package:gms_app/presentation/navigation/guards/auth_guard.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  final AuthStorage _authStorage;

  AppRouter(this._authStorage);

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: AuthRoute.page),
    AutoRoute(
      page: RootRoute.page,
      initial: true,
      children: [
        AutoRoute(
          initial: true,
          page: HomeRoute.page,
          guards: [AuthGuard(_authStorage)],
          children: [
            AutoRoute(page: MapRoute.page, initial: true),
            AutoRoute(page: FriendsRoute.page),
            AutoRoute(page: ProfileRoute.page),
          ],
        ),
      ],
    ),
  ];
}
