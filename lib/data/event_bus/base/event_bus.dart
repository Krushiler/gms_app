import 'dart:async';

abstract class EventBus<T> {
  final StreamController<T> _controller = StreamController<T>.broadcast();

  Stream<T> watchEvents() => _controller.stream;

  void addEvent(T event) {
    _controller.add(event);
  }
}
