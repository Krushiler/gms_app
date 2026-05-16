import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gms_app/presentation/screens/auth/bloc/bloc/auth_bloc.dart';
import 'package:gms_app/presentation/screens/auth/widget/auth_widget.dart';

@RoutePage()
class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context) => AuthBloc(context.read()), child: AuthWidget());
  }
}
