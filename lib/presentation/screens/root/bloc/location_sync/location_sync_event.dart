part of 'location_sync_bloc.dart';

@freezed
class LocationSyncEvent with _$LocationSyncEvent {
  const factory LocationSyncEvent.started() = _Started;
  const factory LocationSyncEvent.syncRequested() = _SyncRequested;
  const factory LocationSyncEvent.locationChanged(Location location) = _LocationChanged;
}
