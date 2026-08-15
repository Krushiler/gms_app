import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gms_app/domain/repositories/auth_repository.dart';
import 'package:gms_app/presentation/util/app_bloc.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part 'auth_bloc.freezed.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> with AppBloc {
  late final AuthRepository _authRepository = inject();

  AuthBloc() : super(const AuthState()) {
    on<_LoginRequested>((event, emit) async {
      emit(state.copyWith(isLoading: true, error: null));
      try {
        await _authRepository.login(event.login, event.password);
        emit(state.copyWith(isLoading: false, isAuthenticated: true));
      } catch (e) {
        emit(state.copyWith(isLoading: false, isAuthenticated: false, error: e.toString()));
      }
    });
  }
}
