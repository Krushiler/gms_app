import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/repositories/friends_repository.dart';
import 'package:gms_app/presentation/util/app_bloc.dart';

part 'map_bloc.freezed.dart';
part 'map_event.dart';
part 'map_state.dart';

class MapBloc extends Bloc<MapEvent, MapState> with AppBloc {
  late final FriendsRepository _friendsRepository = inject();

  MapBloc() : super(const MapState()) {
    on<_Started>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      try {
        final friendLocations = await _friendsRepository.getFriendLocations();
        emit(state.copyWith(friendLocations: friendLocations, isLoading: false));
      } catch (e, stackTrace) {
        debugPrintStack(label: 'MapBloc error: $e', stackTrace: stackTrace);
        emit(state.copyWith(error: e.toString(), isLoading: false));
      }
    });

    on<_FriendLocationsUpdated>((event, emit) {
      emit(state.copyWith(friendLocations: event.friendLocations));
    });

    subscribe(_friendsRepository.watchFriendsLocations(), (event) {
      add(_FriendLocationsUpdated(event));
    });
  }
}
