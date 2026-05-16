part of 'map_bloc.dart';

@freezed
abstract class MapState with _$MapState {
  const factory MapState({
    @Default([]) List<FriendLocation> friendLocations,
    @Default(false) bool isLoading,
    @Default(null) String? error,
  }) = _MapState;
}
