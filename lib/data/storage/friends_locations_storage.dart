import 'dart:async';

import 'package:gms_app/data/storage/base/stream_storage.dart';
import 'package:gms_app/domain/models.dart';
import 'package:injectable/injectable.dart';
import 'package:synchronized/synchronized.dart';

@singleton
class FriendsLocationsStorage extends StreamStorage<List<FriendLocation>> {
  FriendsLocationsStorage() : super(initialValue: []);

  final _lock = Lock();

  Future<T> acquire<T>(FutureOr<T> Function() callback) => _lock.synchronized(callback);
}
