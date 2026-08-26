import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gms_app/presentation/screens/root/bloc/friend_updater/friend_updater_bloc.dart';
import 'package:gms_app/presentation/screens/root/bloc/location_sync/location_sync_bloc.dart';

@RoutePage()
class RootScreen extends StatelessWidget {
  const RootScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LocationSyncBloc(), lazy: false),
        BlocProvider(create: (context) => FriendUpdaterBloc(), lazy: false),
      ],
      child: AutoRouter(),
    );
  }
}
