import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:rxdart/rxdart.dart';

abstract class SecureStorage<T> {
  final T initialValue;

  final T Function(Map<String, dynamic>) fromJson;

  final String key;

  final Map<String, dynamic> Function(T value) toJson;

  late final BehaviorSubject<T> _stream;

  final FlutterSecureStorage _secureStorage;

  SecureStorage({
    required this.initialValue,
    required this.fromJson,
    required this.key,
    required this.toJson,
    required FlutterSecureStorage secureStorage,
  }) : _secureStorage = secureStorage {
    _stream = BehaviorSubject<T>.seeded(initialValue);
  }

  Stream<T> get stream => _stream.stream;

  T get value => _stream.value;

  Future<void> write(T value) async {
    _stream.add(value);
    if (value == null) {
      await _secureStorage.delete(key: key);
    } else {
      await _secureStorage.write(key: key, value: jsonEncode(toJson(value)));
    }
  }

  Future<T> read() async {
    return _stream.value;
  }

  Future<void> clear() async {
    await _secureStorage.delete(key: key);
    _stream.add(initialValue);
  }

  Future<void> init() async {
    try {
      final value = await _secureStorage.read(key: key);
      if (value != null) {
        _stream.add(fromJson(jsonDecode(value)));
      }
    } catch (_) {
      await clear();
    }
  }
}
