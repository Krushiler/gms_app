class LocationLogEntry {
  final int id;
  final double latitude;
  final double longitude;
  final DateTime recordedAt;

  const LocationLogEntry({
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.recordedAt,
  });

  factory LocationLogEntry.fromJson(Map<String, dynamic> json) {
    return LocationLogEntry(
      id: json['id'] as int,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      recordedAt: DateTime.parse(json['recorded_at'] as String),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is LocationLogEntry && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
