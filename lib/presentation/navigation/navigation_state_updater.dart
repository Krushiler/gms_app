import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:gms_app/data/storage/auth_storage.dart';
import 'package:injectable/injectable.dart';

@singleton
class NavigationStateUpdater extends ChangeNotifier {
  final AuthStorage _authStorage;

  bool isAuthenticated = false;

  StreamSubscription? _authSubscription;

  NavigationStateUpdater(this._authStorage) {
    isAuthenticated = _authStorage.value != null;
    _authSubscription = _authStorage.stream.listen((value) {
      final oldValue = isAuthenticated;
      isAuthenticated = value != null;
      
      if (oldValue != isAuthenticated) {
        notifyListeners();
      }
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }
}
