import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:gms_app/data/storage/auth_storage.dart';
import 'package:gms_app/data/storage/is_app_outdated_storage.dart';
import 'package:injectable/injectable.dart';

@singleton
class NavigationStateUpdater extends ChangeNotifier {
  final AuthStorage _authStorage;
  final IsAppOutdatedStorage _isAppOutdatedStorage;

  bool isAuthenticated = false;
  bool isAppOutdated = false;

  StreamSubscription? _authSubscription;
  StreamSubscription? _outdatedSubscription;

  NavigationStateUpdater(this._authStorage, this._isAppOutdatedStorage) {
    isAuthenticated = _authStorage.value != null;
    isAppOutdated = _isAppOutdatedStorage.value;

    _authSubscription = _authStorage.stream.listen((value) {
      final oldValue = isAuthenticated;
      isAuthenticated = value != null;

      if (oldValue != isAuthenticated) {
        notifyListeners();
      }
    });

    _outdatedSubscription = _isAppOutdatedStorage.stream.listen((value) {
      if (isAppOutdated != value) {
        isAppOutdated = value;
        notifyListeners();
      }
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    _outdatedSubscription?.cancel();
    super.dispose();
  }
}
