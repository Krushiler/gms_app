part of 'profile_bloc.dart';

class ProfileState {
  final DataState<User> user;
  final bool isUploadingAvatar;
  final String? feedback;

  const ProfileState({
    this.user = const LoadingDataState(),
    this.isUploadingAvatar = false,
    this.feedback,
  });

  ProfileState copyWith({
    DataState<User>? user,
    bool? isUploadingAvatar,
    String? feedback,
    bool clearFeedback = false,
  }) {
    return ProfileState(
      user: user ?? this.user,
      isUploadingAvatar: isUploadingAvatar ?? this.isUploadingAvatar,
      feedback: clearFeedback ? null : (feedback ?? this.feedback),
    );
  }
}
