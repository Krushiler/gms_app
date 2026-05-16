import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gms_app/data/storage/auth_storage.dart';
import 'package:gms_app/di/app_provider.dart';
import 'package:gms_app/presentation/navigation/app_router.dart';
import 'package:gms_app/presentation/navigation/navigation_state_updater.dart';
import 'package:gms_app/presentation/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final secureStorage = FlutterSecureStorage();

  final authStorage = AuthStorage(secureStorage: secureStorage);

  await Future.wait([authStorage.init()]);

  runApp(AppProvider(authStorage: authStorage, child: App()));
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter(context.read()).config(reevaluateListenable: NavigationStateUpdater(context.read())),
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
    );
  }
}
