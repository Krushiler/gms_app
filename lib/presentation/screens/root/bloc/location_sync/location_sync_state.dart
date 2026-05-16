part of 'location_sync_bloc.dart';

@freezed
abstract class LocationSyncState with _$LocationSyncState {
  const factory LocationSyncState({@Default(false) bool isSyncing, String? error, Location? location}) =
      _LocationSyncState;
}
