import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/presentation/screens/location_history/bloc/location_history_bloc.dart';
import 'package:gms_app/presentation/screens/location_history/widget/location_history_widget.dart';

class LocationHistoryScreen extends StatelessWidget {
  final User friend;

  const LocationHistoryScreen({super.key, required this.friend});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LocationHistoryBloc(friend: friend)..add(LocationHistoryStarted()),
      child: const LocationHistoryWidget(),
    );
  }
}
