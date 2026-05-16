import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gms_app/presentation/screens/map/bloc/bloc/map_bloc.dart';
import 'package:gms_app/presentation/screens/map/widget/map_widget.dart';

@RoutePage()
class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context) => MapBloc(context.read())..add(MapEvent.started()), child: MapWidget());
  }
}
