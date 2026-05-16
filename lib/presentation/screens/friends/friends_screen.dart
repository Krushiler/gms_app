import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gms_app/presentation/screens/friends/bloc/friends_bloc.dart';
import 'package:gms_app/presentation/screens/friends/widget/friends_widget.dart';

@RoutePage()
class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FriendsBloc(context.read())..add(FriendsEvent.started()),
      child: const FriendsWidget(),
    );
  }
}
