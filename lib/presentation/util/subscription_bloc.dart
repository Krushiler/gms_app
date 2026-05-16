import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

mixin SubscriptionBloc<S, E> on Bloc<S, E> {
  final List<StreamSubscription> _subscriptions = [];

  StreamSubscription subscribe<T>(Stream<T> stream, void Function(T) onData) {
    final subscription = stream.listen(onData);
    _subscriptions.add(subscription);
    return subscription;
  }

  void unsubscribe<T>(StreamSubscription<T> subscription) {
    subscription.cancel();
    _subscriptions.remove(subscription);
  }

  @override
  Future<void> close() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    return super.close();
  }
}
