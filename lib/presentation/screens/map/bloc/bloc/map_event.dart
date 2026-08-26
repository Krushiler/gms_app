part of 'map_bloc.dart';

@freezed
class MapEvent with _$MapEvent {
  const factory MapEvent.started() = _Started;

  const factory MapEvent.friendLocationsUpdated(List<FriendLocation> friendLocations) = _FriendLocationsUpdated;
}
