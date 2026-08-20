import 'package:flutter/material.dart';
import 'package:gms_app/di/di.dart';
import 'package:gms_app/presentation/navigation/app_router.dart';
import 'package:gms_app/presentation/navigation/navigation_state_updater.dart';
import 'package:gms_app/presentation/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const App());
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'GMS',
      routerConfig: _appRouter.config(reevaluateListenable: getIt<NavigationStateUpdater>()),
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
    );
  }
}
