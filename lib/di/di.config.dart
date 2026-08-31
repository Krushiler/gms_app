// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter/services.dart' as _i281;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:gms_app/data/api/gms_api.dart' as _i204;
import 'package:gms_app/data/event_bus/message_recieved_event_bus.dart'
    as _i472;
import 'package:gms_app/data/repositories/auth_repository_impl.dart' as _i41;
import 'package:gms_app/data/repositories/chat_repository_impl.dart' as _i1017;
import 'package:gms_app/data/repositories/friends_repository_impl.dart'
    as _i104;
import 'package:gms_app/data/repositories/location_repository_impl.dart'
    as _i870;
import 'package:gms_app/data/storage/auth_storage.dart' as _i350;
import 'package:gms_app/data/storage/database/app_database.dart' as _i686;
import 'package:gms_app/data/storage/friends_locations_storage.dart' as _i953;
import 'package:gms_app/data/ws/ws_api.dart' as _i768;
import 'package:gms_app/data/ws/ws_client.dart' as _i180;
import 'package:gms_app/di/modules/api_module.dart' as _i546;
import 'package:gms_app/di/modules/platform_module.dart' as _i441;
import 'package:gms_app/di/modules/storage_module.dart' as _i874;
import 'package:gms_app/domain/repositories/auth_repository.dart' as _i133;
import 'package:gms_app/domain/repositories/chat_repository.dart' as _i634;
import 'package:gms_app/domain/repositories/friends_repository.dart' as _i437;
import 'package:gms_app/domain/repositories/location_repository.dart' as _i928;
import 'package:gms_app/domain/use_cases/logout_use_case.dart' as _i714;
import 'package:gms_app/data/app_info.dart' as _i1053;
import 'package:gms_app/data/storage/is_app_outdated_storage.dart' as _i1061;
import 'package:gms_app/di/modules/app_module.dart' as _i1055;
import 'package:gms_app/presentation/navigation/guards/app_outdated_guard.dart'
    as _i1063;
import 'package:gms_app/presentation/navigation/guards/auth_guard.dart'
    as _i852;
import 'package:gms_app/presentation/navigation/navigation_state_updater.dart'
    as _i884;
import 'package:gms_app/presentation/notifications/notifications_handler.dart'
    as _i74;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final platformModule = _$PlatformModule();
    final storageModule = _$StorageModule();
    final apiModule = _$ApiModule();
    final appModule = _$AppModule();
    gh.factory<_i281.MethodChannel>(() => platformModule.platformChannel);
    gh.singleton<_i472.MessageRecievedEventBus>(
      () => _i472.MessageRecievedEventBus(),
    );
    gh.singleton<_i686.AppDatabase>(() => _i686.AppDatabase());
    gh.singleton<_i953.FriendsLocationsStorage>(
      () => _i953.FriendsLocationsStorage(),
    );
    gh.singleton<_i1061.IsAppOutdatedStorage>(
      () => _i1061.IsAppOutdatedStorage(),
    );
    gh.singleton<_i180.WsClient>(() => _i180.WsClient());
    gh.singleton<_i558.FlutterSecureStorage>(
      () => storageModule.secureStorage(),
    );
    await gh.singletonAsync<_i350.AuthStorage>(() {
      final i = _i350.AuthStorage(
        secureStorage: gh<_i558.FlutterSecureStorage>(),
      );
      return i.preInit().then((_) => i);
    }, preResolve: true);
    await gh.singletonAsync<_i1053.AppInfo>(
      () => appModule.appInfo(),
      preResolve: true,
    );
    gh.singleton<_i768.WsApi>(
      () => _i768.WsApi(gh<_i180.WsClient>(), gh<_i350.AuthStorage>())..init(),
    );
    gh.singleton<_i884.NavigationStateUpdater>(
      () => _i884.NavigationStateUpdater(
        gh<_i350.AuthStorage>(),
        gh<_i1061.IsAppOutdatedStorage>(),
      ),
    );
    gh.singleton<_i1063.AppOutdatedGuard>(
      () => _i1063.AppOutdatedGuard(gh<_i884.NavigationStateUpdater>()),
    );
    gh.singleton<_i852.AuthGuard>(
      () => _i852.AuthGuard(gh<_i884.NavigationStateUpdater>()),
    );
    gh.singleton<_i361.Dio>(
      () => apiModule.dio(
        gh<_i350.AuthStorage>(),
        gh<_i1061.IsAppOutdatedStorage>(),
        gh<_i1053.AppInfo>(),
      ),
    );
    gh.singleton<_i204.GmsApi>(() => apiModule.gmsApi(gh<_i361.Dio>()));
    gh.singleton<_i634.ChatRepository>(
      () => _i1017.ChatRepositoryImpl(
        gh<_i204.GmsApi>(),
        gh<_i768.WsApi>(),
        gh<_i686.AppDatabase>(),
        gh<_i472.MessageRecievedEventBus>(),
      ),
    );
    gh.lazySingleton<_i133.AuthRepository>(
      () =>
          _i41.AuthRepositoryImpl(gh<_i204.GmsApi>(), gh<_i350.AuthStorage>()),
    );
    gh.lazySingleton<_i928.LocationRepository>(
      () => _i870.LocationRepositoryImpl(
        gh<_i204.GmsApi>(),
        gh<_i350.AuthStorage>(),
      ),
    );
    gh.lazySingleton<_i437.FriendsRepository>(
      () => _i104.FriendsRepositoryImpl(
        gh<_i204.GmsApi>(),
        gh<_i768.WsApi>(),
        gh<_i953.FriendsLocationsStorage>(),
      ),
    );
    await gh.singletonAsync<_i74.NotificationsHandler>(
      () {
        final i = _i74.NotificationsHandler(gh<_i133.AuthRepository>());
        return i.setup().then((_) => i);
      },
      preResolve: true,
      dispose: (i) => i.dispose(),
    );
    gh.factory<_i714.LogoutUseCase>(
      () => _i714.LogoutUseCase(gh<_i133.AuthRepository>()),
    );
    return this;
  }
}

class _$PlatformModule extends _i441.PlatformModule {}

class _$StorageModule extends _i874.StorageModule {}

class _$ApiModule extends _i546.ApiModule {}

class _$AppModule extends _i1055.AppModule {}
