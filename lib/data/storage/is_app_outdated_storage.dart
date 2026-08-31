import 'package:gms_app/data/storage/base/stream_storage.dart';
import 'package:injectable/injectable.dart';

@singleton
class IsAppOutdatedStorage extends StreamStorage<bool> {
  IsAppOutdatedStorage() : super(initialValue: false);
}
