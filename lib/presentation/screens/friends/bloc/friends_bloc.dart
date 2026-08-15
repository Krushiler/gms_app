import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/repositories/friends_repository.dart';
import 'package:gms_app/presentation/util/app_bloc.dart';

part 'friends_event.dart';
part 'friends_state.dart';
part 'friends_bloc.freezed.dart';

class FriendsBloc extends Bloc<FriendsEvent, FriendsState> with AppBloc {
  late final FriendsRepository _friendsRepository = inject();

  FriendsBloc() : super(const FriendsState()) {
    on<_Started>((event, emit) {
      add(FriendsEvent.friendsRequested());
      add(FriendsEvent.incomingFriendsRequested());
      add(FriendsEvent.outgoingFriendsRequested());
    });
    on<_FriendsRequested>((event, emit) async {
      emit(state.copyWith(friends: const LoadingDataState()));
      try {
        final friends = await _friendsRepository.getFriends();
        emit(state.copyWith(friends: SuccessDataState(friends)));
      } catch (e) {
        emit(state.copyWith(friends: ErrorDataState(e.toString())));
      }
    });
    on<_IncomingFriendsRequested>((event, emit) async {
      emit(state.copyWith(incomingFriends: const LoadingDataState()));
      try {
        final friends = await _friendsRepository.getIncomingFriends();
        emit(state.copyWith(incomingFriends: SuccessDataState(friends)));
      } catch (e) {
        emit(state.copyWith(incomingFriends: ErrorDataState(e.toString())));
      }
    });
    on<_OutgoingFriendsRequested>((event, emit) async {
      emit(state.copyWith(outgoingFriends: const LoadingDataState()));
      try {
        final friends = await _friendsRepository.getOutgoingFriends();
        emit(state.copyWith(outgoingFriends: SuccessDataState(friends)));
      } catch (e) {
        emit(state.copyWith(outgoingFriends: ErrorDataState(e.toString())));
      }
    });
  }
}
