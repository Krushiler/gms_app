import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gms_app/presentation/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData get light {
    final inter = GoogleFonts.interTextTheme();
    final dmSans = GoogleFonts.dmSans();
    final radius14 = BorderRadius.circular(14);
    final radius16 = BorderRadius.circular(16);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.canvas,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: Colors.white,
        secondary: AppColors.purple,
        surface: AppColors.surface,
        onSurface: AppColors.text,
        error: AppColors.danger,
        outline: AppColors.border,
      ),
      textTheme: inter.copyWith(
        displaySmall: dmSans.copyWith(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: AppColors.text,
          letterSpacing: -0.5,
        ),
        headlineMedium: dmSans.copyWith(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.text),
        headlineSmall: dmSans.copyWith(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.text),
        titleLarge: dmSans.copyWith(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.text),
        titleMedium: dmSans.copyWith(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.text),
        titleSmall: dmSans.copyWith(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.text),
        bodyLarge: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w400, color: AppColors.text),
        bodyMedium: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.muted),
        bodySmall: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.muted),
        labelLarge: dmSans.copyWith(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
        labelMedium: dmSans.copyWith(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.muted),
        labelSmall: dmSans.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: AppColors.slate400,
          letterSpacing: 0.8,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: dmSans.copyWith(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.text),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      dividerColor: AppColors.hairline,
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.text,
        contentTextStyle: GoogleFonts.inter(fontSize: 14, color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.inputFill,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: GoogleFonts.inter(fontSize: 15, color: AppColors.slate400),
        labelStyle: GoogleFonts.inter(fontSize: 15, color: AppColors.muted),
        border: OutlineInputBorder(borderRadius: radius14, borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: radius14, borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
          borderRadius: radius14,
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: radius14,
          borderSide: const BorderSide(color: AppColors.danger, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size.fromHeight(54),
          shape: RoundedRectangleBorder(borderRadius: radius16),
          textStyle: dmSans.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size.fromHeight(54),
          shape: RoundedRectangleBorder(borderRadius: radius16),
          textStyle: dmSans.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.muted,
          side: const BorderSide(color: AppColors.border),
          minimumSize: const Size.fromHeight(54),
          shape: RoundedRectangleBorder(borderRadius: radius16),
          textStyle: dmSans.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.all(Colors.white),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? AppColors.primary : AppColors.border,
        ),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titleTextStyle: dmSans.copyWith(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.text),
        contentTextStyle: GoogleFonts.inter(fontSize: 14, color: AppColors.muted, height: 1.5),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        showDragHandle: false,
      ),
    );
  }
}
