part of 'friends_bloc.dart';

@freezed
sealed class FriendsEvent with _$FriendsEvent {
  const factory FriendsEvent.started() = _Started;

  const factory FriendsEvent.friendsRequested() = _FriendsRequested;

  const factory FriendsEvent.incomingFriendsRequested() = _IncomingFriendsRequested;

  const factory FriendsEvent.outgoingFriendsRequested() = _OutgoingFriendsRequested;

  const factory FriendsEvent.friendRequestSent(String friendLogin) = _FriendRequestSent;

  const factory FriendsEvent.friendRequestAccepted(int userId) = _FriendRequestAccepted;

  const factory FriendsEvent.friendRequestRejected(int userId) = _FriendRequestRejected;

  const factory FriendsEvent.friendRequestCancelled(int userId) = _FriendRequestCancelled;

  const factory FriendsEvent.locationSharingToggled({required int userId, required bool share}) =
      _LocationSharingToggled;

  const factory FriendsEvent.feedbackCleared() = _FeedbackCleared;
}
