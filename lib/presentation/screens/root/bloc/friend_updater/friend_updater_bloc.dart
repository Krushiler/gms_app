import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gms_app/domain/repositories/friends_repository.dart';
import 'package:gms_app/presentation/util/app_bloc.dart';

class FriendUpdaterBloc extends Bloc<FriendUpdaterEvent, FriendUpdaterState> with AppBloc {
  late final FriendsRepository _friendsRepository = inject();

  FriendUpdaterBloc() : super(const FriendUpdaterState()) {
    subscribe(_friendsRepository.updateFriendsLocations(), (event) {});
  }
}

final class FriendUpdaterState {
  const FriendUpdaterState();
}

sealed class FriendUpdaterEvent {
  const FriendUpdaterEvent();
}
