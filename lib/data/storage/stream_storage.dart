import 'package:rxdart/rxdart.dart';

abstract class StreamStorage<T> {
  final BehaviorSubject<T> _subject;

  StreamStorage({required T initialValue}) : _subject = BehaviorSubject<T>.seeded(initialValue);

  Stream<T> get stream => _subject.stream;

  T get value => _subject.value;

  void write(T value) {
    _subject.add(value);
  }
}
