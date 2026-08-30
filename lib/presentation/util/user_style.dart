import 'package:flutter/material.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/generated/l10n.dart';
import 'package:gms_app/presentation/theme/app_colors.dart';

extension UserStyle on User {
  String get displayName {
    if (username.trim().isNotEmpty) return username.trim();
    if (login.trim().isNotEmpty) return login.trim();
    return S.current.userFallback(id);
  }

  String get initials {
    final name = displayName;
    final parts = name.split(RegExp(r'[\s._-]+')).where((part) => part.isNotEmpty).toList();
    if (parts.length >= 2) {
      return '${parts.first[0]}${parts[1][0]}'.toUpperCase();
    }
    if (name.length >= 2) return name.substring(0, 2).toUpperCase();
    if (name.isNotEmpty) return name[0].toUpperCase();
    return '?';
  }

  Color get avatarColor => AppColors.avatarPalette[id.abs() % AppColors.avatarPalette.length];
}

String formatRelativeTime(DateTime date) {
  final diff = DateTime.now().difference(date);
  final s = S.current;
  if (diff.inSeconds < 45) return s.justNow;
  if (diff.inMinutes < 60) return s.minutesAgo(diff.inMinutes);
  if (diff.inHours < 24) return s.hoursAgo(diff.inHours);
  return s.daysAgo(diff.inDays);
}

String formatDistanceMeters(double meters) {
  final s = S.current;
  if (meters < 1000) return s.distanceMeters(meters.round());
  return s.distanceKilometers((meters / 1000).toStringAsFixed(1));
}
