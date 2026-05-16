part of 'friends_bloc.dart';

@freezed
sealed class FriendsEvent with _$FriendsEvent {
  const factory FriendsEvent.started() = _Started;

  const factory FriendsEvent.friendsRequested() = _FriendsRequested;

  const factory FriendsEvent.incomingFriendsRequested() = _IncomingFriendsRequested;

  const factory FriendsEvent.outgoingFriendsRequested() = _OutgoingFriendsRequested;
}
