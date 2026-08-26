part of 'profile_bloc.dart';

sealed class ProfileEvent {
  const ProfileEvent();
}

final class ProfileStarted extends ProfileEvent {
  const ProfileStarted();
}

final class ProfileAvatarUpdateRequested extends ProfileEvent {
  final Uint8List data;
  final String? mimeType;

  const ProfileAvatarUpdateRequested(this.data, {this.mimeType});
}

final class ProfileUsernameUpdateRequested extends ProfileEvent {
  final String username;

  const ProfileUsernameUpdateRequested(this.username);
}

final class ProfileFeedbackCleared extends ProfileEvent {
  const ProfileFeedbackCleared();
}
