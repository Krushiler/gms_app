import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/repositories/auth_repository.dart';
import 'package:gms_app/generated/l10n.dart';
import 'package:gms_app/presentation/util/app_bloc.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> with AppBloc {
  late final AuthRepository _authRepository = inject();

  ProfileBloc() : super(const ProfileState()) {
    on<ProfileStarted>(_onStarted);
    on<ProfileAvatarUpdateRequested>(_onAvatarUpdateRequested);
    on<ProfileUsernameUpdateRequested>(_onUsernameUpdateRequested);
    on<ProfileFeedbackCleared>(_onFeedbackCleared);
  }

  Future<void> _onStarted(ProfileStarted event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(user: const LoadingDataState()));
    try {
      final user = await _authRepository.getMe();
      emit(state.copyWith(user: SuccessDataState(user)));
    } catch (e) {
      emit(state.copyWith(user: ErrorDataState(_errorMessage(e))));
    }
  }

  Future<void> _onAvatarUpdateRequested(ProfileAvatarUpdateRequested event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(isUploadingAvatar: true, feedback: null));
    try {
      final user = await _authRepository.updateAvatar(event.data, mimeType: event.mimeType);
      emit(state.copyWith(user: SuccessDataState(user), isUploadingAvatar: false, feedback: S.current.avatarUpdated));
    } catch (e, s) {
      debugPrintStack(stackTrace: s);
      emit(state.copyWith(isUploadingAvatar: false, feedback: _errorMessage(e)));
    }
  }

  Future<void> _onUsernameUpdateRequested(ProfileUsernameUpdateRequested event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(isUpdatingUsername: true, feedback: null));
    try {
      final user = await _authRepository.updateUsername(event.username);
      emit(
        state.copyWith(user: SuccessDataState(user), isUpdatingUsername: false, feedback: S.current.usernameUpdated),
      );
    } catch (e, s) {
      debugPrintStack(stackTrace: s);
      emit(state.copyWith(isUpdatingUsername: false, feedback: _errorMessage(e)));
    }
  }

  void _onFeedbackCleared(ProfileFeedbackCleared event, Emitter<ProfileState> emit) {
    emit(state.copyWith(clearFeedback: true));
  }

  String _errorMessage(Object error) {
    if (error is DioException) {
      final data = error.response?.data;
      if (data is Map && data['detail'] is String) {
        return data['detail'] as String;
      }
    }
    return error.toString();
  }
}
