import 'package:flutter/material.dart';

abstract final class AppColors {
  static const bg = Color(0xFFF4F5F9);
  static const canvas = Color(0xFFF8FAFC);
  static const surface = Color(0xFFFFFFFF);
  static const primary = Color(0xFF2563EB);
  static const primaryDark = Color(0xFF1D4ED8);
  static const primarySoft = Color(0xFFEFF6FF);
  static const primaryRing = Color(0xFFBFDBFE);
  static const purple = Color(0xFF7C3AED);
  static const online = Color(0xFF22C55E);
  static const offline = Color(0xFF94A3B8);
  static const live = Color(0xFF3B82F6);
  static const text = Color(0xFF0F172A);
  static const muted = Color(0xFF64748B);
  static const border = Color(0xFFE2E8F0);
  static const hairline = Color(0xFFF1F5F9);
  static const inputFill = Color(0xFFF1F5F9);
  static const danger = Color(0xFFEF4444);
  static const dangerSoft = Color(0xFFFEF2F2);
  static const warning = Color(0xFFF59E0B);
  static const successSoft = Color(0xFFF0FDF4);
  static const slate400 = Color(0xFF94A3B8);
  static const slate300 = Color(0xFFCBD5E1);

  static const loginGradient = [Color(0xFFEEF2FF), Color(0xFFF0F9FF), Color(0xFFF5F3FF)];

  static const primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, purple],
  );

  static const avatarPalette = [
    Color(0xFF8B5CF6),
    Color(0xFFF59E0B),
    Color(0xFFEC4899),
    Color(0xFF10B981),
    Color(0xFF2563EB),
    Color(0xFFEF4444),
    Color(0xFF06B6D4),
    Color(0xFF7C3AED),
  ];
}
