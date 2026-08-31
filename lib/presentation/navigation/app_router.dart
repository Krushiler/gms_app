import 'package:auto_route/auto_route.dart';
import 'package:gms_app/di/di.dart';
import 'package:gms_app/presentation/navigation/app_router.gr.dart';
import 'package:gms_app/presentation/navigation/guards/app_outdated_guard.dart';
import 'package:gms_app/presentation/navigation/guards/auth_guard.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: AppOutdatedRoute.page),
    AutoRoute(page: AuthRoute.page, guards: [getIt.get<AppOutdatedGuard>()]),
    AutoRoute(
      page: RootRoute.page,
      initial: true,
      guards: [getIt.get<AppOutdatedGuard>()],
      children: [
        AutoRoute(
          initial: true,
          page: HomeRoute.page,
          guards: [getIt.get<AuthGuard>()],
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
