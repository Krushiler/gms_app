import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gms_app/domain/repositories/chat_repository.dart';
import 'package:gms_app/domain/repositories/friends_repository.dart';
import 'package:gms_app/presentation/util/app_bloc.dart';

class FriendUpdaterBloc extends Bloc<FriendUpdaterEvent, FriendUpdaterState> with AppBloc {
  late final FriendsRepository _friendsRepository = inject();
  late final ChatRepository _chatRepository = inject();

  FriendUpdaterBloc() : super(const FriendUpdaterState()) {
    subscribe(_friendsRepository.updateFriendsLocations(), (event) {});
    subscribe(_chatRepository.updateMessages(), (event) {});
  }
}

final class FriendUpdaterState {
  const FriendUpdaterState();
}

sealed class FriendUpdaterEvent {
  const FriendUpdaterEvent();
}
