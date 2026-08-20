import 'package:flutter/widgets.dart';
import 'package:gms_app/data/storage/auth_storage.dart';
import 'package:injectable/injectable.dart';

@singleton
class NavigationStateUpdater extends ChangeNotifier {
  final AuthStorage _authStorage;

  bool isAuthenticated = false;

  NavigationStateUpdater(this._authStorage) {
    isAuthenticated = _authStorage.value != null;
    _authStorage.stream.listen((value) {
      final oldValue = isAuthenticated;
      isAuthenticated = value != null;
      if (oldValue != isAuthenticated) {
        notifyListeners();
      }
    });
  }
}
