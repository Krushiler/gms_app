part of 'profile_bloc.dart';

class ProfileState {
  final DataState<User> user;
  final bool isUploadingAvatar;
  final bool isUpdatingUsername;
  final String? feedback;

  const ProfileState({
    this.user = const LoadingDataState(),
    this.isUploadingAvatar = false,
    this.isUpdatingUsername = false,
    this.feedback,
  });

  ProfileState copyWith({
    DataState<User>? user,
    bool? isUploadingAvatar,
    bool? isUpdatingUsername,
    String? feedback,
    bool clearFeedback = false,
  }) {
    return ProfileState(
      user: user ?? this.user,
      isUploadingAvatar: isUploadingAvatar ?? this.isUploadingAvatar,
      isUpdatingUsername: isUpdatingUsername ?? this.isUpdatingUsername,
      feedback: clearFeedback ? null : (feedback ?? this.feedback),
    );
  }
}
