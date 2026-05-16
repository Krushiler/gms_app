import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:gms_app/data/api/dio_factory.dart';
import 'package:gms_app/data/api/gms_api.dart';
import 'package:gms_app/data/repositories/auth_repository_impl.dart';
import 'package:gms_app/data/repositories/friends_repository_impl.dart';
import 'package:gms_app/data/repositories/location_repository_impl.dart';
import 'package:gms_app/data/storage/auth_storage.dart';
import 'package:gms_app/domain/repositories/auth_repository.dart';
import 'package:gms_app/domain/repositories/friends_repository.dart';
import 'package:gms_app/domain/repositories/location_repository.dart';
import 'package:gms_app/domain/use_cases/logout_use_case.dart';
import 'package:provider/provider.dart';

class AppProvider extends StatelessWidget {
  final AuthStorage authStorage;
  final Widget child;

  const AppProvider({super.key, required this.child, required this.authStorage});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<Dio>(create: (context) => DioFactory.createDio(authStorage)),
        Provider<GmsApi>(create: (context) => GmsApi.create(context.read())),
        Provider<AuthStorage>.value(value: authStorage),
      ],
      child: MultiProvider(
        providers: [
          Provider<AuthRepository>(create: (context) => AuthRepositoryImpl(context.read(), context.read())),
          Provider<LocationRepository>(create: (context) => LocationRepositoryImpl(context.read())),
          Provider<FriendsRepository>(create: (context) => FriendsRepositoryImpl(context.read())),
        ],
        child: MultiProvider(
          providers: [Provider<LogoutUseCase>(create: (context) => LogoutUseCase(context.read()))],
          child: child,
        ),
      ),
    );
  }
}
