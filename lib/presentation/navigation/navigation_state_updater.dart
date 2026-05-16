import 'package:flutter/widgets.dart';
import 'package:gms_app/data/storage/auth_storage.dart';

class NavigationStateUpdater extends ChangeNotifier {
  final AuthStorage _authStorage;

  NavigationStateUpdater(this._authStorage) {
    _authStorage.stream.listen((value) {
      update();
    });
  }

  void update() {
    notifyListeners();
  }
}
