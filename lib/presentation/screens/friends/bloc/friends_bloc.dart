import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/repositories/friends_repository.dart';
import 'package:gms_app/generated/l10n.dart';
import 'package:gms_app/presentation/util/app_bloc.dart';

part 'friends_event.dart';
part 'friends_state.dart';
part 'friends_bloc.freezed.dart';

class FriendsBloc extends Bloc<FriendsEvent, FriendsState> with AppBloc {
  late final FriendsRepository _friendsRepository = inject();

  FriendsBloc() : super(const FriendsState()) {
    on<_Started>((event, emit) {
      add(FriendsEvent.friendsRequested(refresh: true));
      add(FriendsEvent.incomingFriendsRequested(refresh: true));
      add(FriendsEvent.outgoingFriendsRequested(refresh: true));
    });
    on<_FriendsRequested>((event, emit) async {
      if (event.refresh) emit(state.copyWith(friends: const LoadingDataState()));
      try {
        final friends = await _friendsRepository.getFriends();
        emit(state.copyWith(friends: SuccessDataState(friends)));
      } catch (e) {
        emit(state.copyWith(friends: ErrorDataState(_errorMessage(e))));
      }
    });
    on<_IncomingFriendsRequested>((event, emit) async {
      if (event.refresh) emit(state.copyWith(incomingFriends: const LoadingDataState()));
      try {
        final friends = await _friendsRepository.getIncomingFriends();
        emit(state.copyWith(incomingFriends: SuccessDataState(friends)));
      } catch (e) {
        emit(state.copyWith(incomingFriends: ErrorDataState(_errorMessage(e))));
      }
    });
    on<_OutgoingFriendsRequested>((event, emit) async {
      if (event.refresh) emit(state.copyWith(outgoingFriends: const LoadingDataState()));
      try {
        final friends = await _friendsRepository.getOutgoingFriends();
        emit(state.copyWith(outgoingFriends: SuccessDataState(friends)));
      } catch (e) {
        emit(state.copyWith(outgoingFriends: ErrorDataState(_errorMessage(e))));
      }
    });
    on<_FriendRequestSent>((event, emit) async {
      emit(state.copyWith(isSendingInvite: true, feedback: null));
      try {
        await _friendsRepository.sendFriendRequest(event.friendLogin);
        emit(state.copyWith(isSendingInvite: false, feedback: S.current.friendRequestSent));
        add(FriendsEvent.outgoingFriendsRequested());
      } catch (e) {
        emit(state.copyWith(isSendingInvite: false, feedback: _errorMessage(e)));
      }
    });
    on<_FriendRequestAccepted>((event, emit) async {
      emit(state.copyWith(actingOnUserId: event.userId, feedback: null));
      try {
        await _friendsRepository.acceptFriendRequest(event.userId);
        emit(state.copyWith(actingOnUserId: null, feedback: S.current.friendRequestAccepted));
        add(FriendsEvent.friendsRequested());
        add(FriendsEvent.incomingFriendsRequested());
      } catch (e) {
        emit(state.copyWith(actingOnUserId: null, feedback: _errorMessage(e)));
      }
    });
    on<_FriendRequestRejected>((event, emit) async {
      emit(state.copyWith(actingOnUserId: event.userId, feedback: null));
      try {
        await _friendsRepository.rejectFriendRequest(event.userId);
        emit(state.copyWith(actingOnUserId: null, feedback: S.current.friendRequestDeclined));
        add(FriendsEvent.incomingFriendsRequested());
      } catch (e) {
        emit(state.copyWith(actingOnUserId: null, feedback: _errorMessage(e)));
      }
    });
    on<_FriendRequestCancelled>((event, emit) async {
      emit(state.copyWith(actingOnUserId: event.userId, feedback: null));
      try {
        await _friendsRepository.cancelFriendRequest(event.userId);
        emit(state.copyWith(actingOnUserId: null, feedback: S.current.friendRequestCancelled));
        add(FriendsEvent.outgoingFriendsRequested());
      } catch (e) {
        emit(state.copyWith(actingOnUserId: null, feedback: _errorMessage(e)));
      }
    });
    on<_LocationSharingToggled>((event, emit) async {
      emit(state.copyWith(actingOnUserId: event.userId, feedback: null));
      final previousFriends = state.friends;
      if (previousFriends is SuccessDataState<List<User>>) {
        emit(
          state.copyWith(
            friends: SuccessDataState([
              for (final friend in previousFriends.data)
                if (friend.id == event.userId) friend.copyWith(locationShared: event.share) else friend,
            ]),
          ),
        );
      }
      try {
        if (event.share) {
          await _friendsRepository.shareLocation(event.userId);
        } else {
          await _friendsRepository.unshareLocation(event.userId);
        }
        emit(
          state.copyWith(
            actingOnUserId: null,
            feedback: event.share ? S.current.locationShared : S.current.locationSharingStopped,
          ),
        );
      } catch (e) {
        emit(state.copyWith(actingOnUserId: null, friends: previousFriends, feedback: _errorMessage(e)));
      }
    });
    on<_FeedbackCleared>((event, emit) {
      emit(state.copyWith(feedback: null));
    });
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
