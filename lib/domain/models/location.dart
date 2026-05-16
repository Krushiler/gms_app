part of '../models.dart';

@freezed
abstract class Location with _$Location {
  const factory Location({required double latitude, required double longitude}) = _Location;

  factory Location.fromJson(Map<String, dynamic> json) => _$LocationFromJson(json);
}
