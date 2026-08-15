import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gms_app/di/di.dart';

mixin AppBloc<S> on BlocBase<S> {
  T inject<T extends Object>() => getIt.get<T>();

  final List<StreamSubscription> _subscriptions = [];

  StreamSubscription<T> subscribe<T>(
    Stream<T> stream,
    void Function(T) onData, {
    void Function(Object, StackTrace)? onError,
  }) {
    final subscription = stream.listen(onData, onError: onError);
    _subscriptions.add(subscription);
    return subscription;
  }

  void unsubscribe<T>(StreamSubscription<T> subscription) {
    subscription.cancel();
    _subscriptions.remove(subscription);
  }

  @override
  Future<void> close() async {
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }
    return super.close();
  }
}
