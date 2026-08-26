import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/repositories/location_repository.dart';
import 'package:gms_app/presentation/util/app_bloc.dart';

part 'location_sync_event.dart';
part 'location_sync_state.dart';
part 'location_sync_bloc.freezed.dart';

class LocationSyncBloc extends Bloc<LocationSyncEvent, LocationSyncState> with AppBloc {
  late final LocationRepository _locationRepository = inject();

  LocationSyncBloc() : super(const LocationSyncState()) {
    on<_Started>((event, emit) async {
      await _locationRepository.startSyncingLocation();
    });
    on<_SyncRequested>((event, emit) async {
      if (state.isSyncing) return;
      subscribe(_locationRepository.getLocationStream(), (location) {
        add(LocationSyncEvent.locationChanged(location));
      });
      emit(state.copyWith(isSyncing: true));
    });

    on<_LocationChanged>((event, emit) async {
      emit(state.copyWith(location: event.location));
      try {
        await _locationRepository.syncLocation(event.location);
      } catch (e) {
        emit(state.copyWith(error: e.toString()));
      }
    });
  }
}
