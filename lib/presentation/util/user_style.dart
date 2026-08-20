import 'package:flutter/material.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/presentation/theme/app_colors.dart';

extension UserStyle on User {
  String get displayName {
    if (username.trim().isNotEmpty) return username.trim();
    if (login.trim().isNotEmpty) return login.trim();
    return 'User $id';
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
  if (diff.inSeconds < 45) return 'Just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
  if (diff.inHours < 24) return '${diff.inHours}h ago';
  return '${diff.inDays}d ago';
}

String formatDistanceMeters(double meters) {
  if (meters < 1000) return '${meters.round()} m';
  return '${(meters / 1000).toStringAsFixed(1)} km';
}
