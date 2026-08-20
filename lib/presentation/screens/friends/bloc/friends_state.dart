part of 'friends_bloc.dart';

@freezed
sealed class FriendsState with _$FriendsState {
  const factory FriendsState({
    @Default(LoadingDataState()) DataState<List<User>> friends,
    @Default(LoadingDataState()) DataState<List<User>> incomingFriends,
    @Default(LoadingDataState()) DataState<List<User>> outgoingFriends,
    @Default(false) bool isSendingInvite,
    int? actingOnUserId,
    String? feedback,
  }) = _FriendsState;
}
