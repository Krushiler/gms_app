import 'package:collection/collection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/models/location_log_entry.dart';
import 'package:gms_app/domain/repositories/friends_repository.dart';
import 'package:gms_app/presentation/util/app_bloc.dart';

class LocationHistoryBloc extends Bloc<LocationHistoryEvent, LocationHistoryState> with AppBloc {
  late final FriendsRepository _friendsRepository = inject();

  LocationHistoryBloc({required User friend})
      : super(
          LocationHistoryState(
            friend: friend,
            from: DateTime.now().subtract(const Duration(hours: 1)),
          ),
        ) {
    on<LocationHistoryStarted>(_onStarted);
    on<LocationHistoryRangeChanged>(_onRangeChanged);
    on<LocationHistoryPointSelected>(_onPointSelected);
    on<LocationHistoryLiveUpdated>(_onLiveUpdated);

    subscribe(_friendsRepository.watchFriendsLocations(), (locations) {
      final live = locations.firstWhereOrNull((location) => location.user.id == friend.id);
      if (live != null) add(LocationHistoryLiveUpdated(live));
    });
  }

  Future<void> _onStarted(LocationHistoryStarted event, Emitter<LocationHistoryState> emit) async {
    await _loadLog(emit);
  }

  Future<void> _onRangeChanged(LocationHistoryRangeChanged event, Emitter<LocationHistoryState> emit) async {
    emit(
      state.copyWith(
        from: event.from,
        to: event.to,
        clearTo: event.to == null,
        clearSelectedEntry: true,
      ),
    );
    await _loadLog(emit);
  }

  Future<void> _loadLog(Emitter<LocationHistoryState> emit) async {
    emit(state.copyWith(isLoading: true, clearError: true, clearSelectedEntry: true));
    try {
      final entries = await _friendsRepository.getFriendLocationLog(
        state.friend.id,
        from: state.from,
        to: state.to,
      );
      FriendLocation? live = state.liveLocation;
      try {
        live = await _friendsRepository.getFriendLocation(state.friend.id);
      } catch (_) {}
      emit(state.copyWith(isLoading: false, entries: entries, liveLocation: live, clearError: true));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void _onPointSelected(LocationHistoryPointSelected event, Emitter<LocationHistoryState> emit) {
    if (event.entry == null) {
      emit(state.copyWith(clearSelectedEntry: true));
      return;
    }
    emit(state.copyWith(selectedEntry: event.entry));
  }

  void _onLiveUpdated(LocationHistoryLiveUpdated event, Emitter<LocationHistoryState> emit) {
    emit(state.copyWith(liveLocation: event.location));
  }
}

sealed class LocationHistoryEvent {}

class LocationHistoryStarted extends LocationHistoryEvent {}

class LocationHistoryRangeChanged extends LocationHistoryEvent {
  final DateTime from;
  final DateTime? to;

  LocationHistoryRangeChanged({required this.from, this.to});
}

class LocationHistoryPointSelected extends LocationHistoryEvent {
  final LocationLogEntry? entry;

  LocationHistoryPointSelected(this.entry);
}

class LocationHistoryLiveUpdated extends LocationHistoryEvent {
  final FriendLocation location;

  LocationHistoryLiveUpdated(this.location);
}

class LocationHistoryState {
  final User friend;
  final DateTime from;
  final DateTime? to;
  final bool isLoading;
  final List<LocationLogEntry> entries;
  final LocationLogEntry? selectedEntry;
  final FriendLocation? liveLocation;
  final String? error;

  const LocationHistoryState({
    required this.friend,
    required this.from,
    this.to,
    this.isLoading = true,
    this.entries = const [],
    this.selectedEntry,
    this.liveLocation,
    this.error,
  });

  bool get showLivePin => to == null;

  FriendLocation? get friendPin {
    if (!showLivePin) return null;
    if (liveLocation != null) return liveLocation;
    if (entries.isEmpty) return null;
    final last = entries.last;
    return FriendLocation(
      user: friend,
      latitude: last.latitude,
      longitude: last.longitude,
      updatedAt: last.recordedAt,
    );
  }

  LocationHistoryState copyWith({
    DateTime? from,
    DateTime? to,
    bool clearTo = false,
    bool? isLoading,
    List<LocationLogEntry>? entries,
    LocationLogEntry? selectedEntry,
    bool clearSelectedEntry = false,
    FriendLocation? liveLocation,
    String? error,
    bool clearError = false,
  }) {
    return LocationHistoryState(
      friend: friend,
      from: from ?? this.from,
      to: clearTo ? null : to ?? this.to,
      isLoading: isLoading ?? this.isLoading,
      entries: entries ?? this.entries,
      selectedEntry: clearSelectedEntry ? null : selectedEntry ?? this.selectedEntry,
      liveLocation: liveLocation ?? this.liveLocation,
      error: clearError ? null : error ?? this.error,
    );
  }
}
