import 'package:gms_app/data/storage/base/stream_storage.dart';
import 'package:gms_app/domain/models.dart';
import 'package:injectable/injectable.dart';

@singleton
class FriendsLocationsStorage extends StreamStorage<List<FriendLocation>> {
  FriendsLocationsStorage() : super(initialValue: []);
}
