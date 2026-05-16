import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gms_app/domain/use_cases/logout_use_case.dart';
import 'package:provider/provider.dart';

@RoutePage()
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Column(
        children: [
          Text('Profile'),
          ElevatedButton(
            onPressed: () {
              context.read<LogoutUseCase>().call();
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
