import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gms_app/di/di.dart';
import 'package:gms_app/generated/l10n.dart';
import 'package:gms_app/presentation/theme/app_colors.dart';
import 'package:gms_app/presentation/widgets/gradient_button.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationPermissionWatcher extends StatefulWidget {
  final Widget child;
  final VoidCallback onPermissionGrantedWhenInUse;
  final VoidCallback onPermissionGrantedAlways;

  const LocationPermissionWatcher({
    super.key,
    required this.child,
    required this.onPermissionGrantedWhenInUse,
    required this.onPermissionGrantedAlways,
  });

  @override
  State<LocationPermissionWatcher> createState() => _LocationPermissionWatcherState();
}

class _LocationPermissionWatcherState extends State<LocationPermissionWatcher> {
  bool isRejected = false;
  bool _batteryPromptShown = false;

  Future<void> checkLocationPermissionWhenInUse() async {
    final value = await Permission.location.status;
    if (value.isGranted) {
      widget.onPermissionGrantedWhenInUse();
    } else if (value.isPermanentlyDenied) {
      setState(() {
        isRejected = true;
      });
    } else {
      final result = await Permission.location.request();
      if (result.isGranted) {
        widget.onPermissionGrantedWhenInUse();
      } else {
        setState(() {
          isRejected = true;
        });
      }
    }
  }

  Future<void> checkLocationPermissionAlways() async {
    if (kIsWeb) return;
    final value = await Permission.locationAlways.status;
    if (value.isGranted) {
      await _onAlwaysGranted();
    } else if (value.isPermanentlyDenied) {
      setState(() {
        isRejected = true;
      });
    } else {
      final result = await Permission.locationAlways.request();
      if (result.isGranted) {
        await _onAlwaysGranted();
      } else {
        setState(() {
          isRejected = true;
        });
      }
    }
  }

  Future<void> _onAlwaysGranted() async {
    await _requestNotificationPermission();
    widget.onPermissionGrantedAlways();
    await _suggestInstallTile();
    // await _maybePromptBatteryOptimization();
  }

  Future<void> _requestNotificationPermission() async {
    final status = await Permission.notification.status;
    if (status.isGranted || status.isPermanentlyDenied) return;

    await Permission.notification.request();
  }

  Future<void> _suggestInstallTile() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android || !mounted) return;

    try {
      await getIt<MethodChannel>().invokeMethod<bool>('requestAddLocationTile');
    } catch (_) {
      // Unsupported on this device / OS version.
    }
  }

  Future<void> _maybePromptBatteryOptimization() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android || _batteryPromptShown || !mounted) return;

    final channel = getIt<MethodChannel>();
    final isOptimized = await channel.invokeMethod<bool>('isBatteryOptimizationEnabled') ?? false;
    if (!isOptimized || !mounted) return;

    _batteryPromptShown = true;

    await showDialog<void>(
      context: context,
      builder: (context) {
        final s = S.of(context);
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.battery_saver_rounded, color: Colors.white, size: 28),
                ),
                const SizedBox(height: 16),
                Text(
                  s.batteryOptimizationTitle,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.text),
                ),
                const SizedBox(height: 8),
                Text(
                  s.batteryOptimizationBody,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(fontSize: 14, color: AppColors.muted, height: 1.5),
                ),
                const SizedBox(height: 20),
                GradientButton(
                  label: s.openSettingsLower,
                  icon: Icons.settings_rounded,
                  onPressed: () async {
                    Navigator.of(context).pop();
                    await channel.invokeMethod<void>('openBatteryOptimizationSettings');
                  },
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(
                    s.notNow,
                    style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.muted),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> checkPermissions() async {
    await checkLocationPermissionWhenInUse();
    await checkLocationPermissionAlways();
  }

  @override
  void initState() {
    super.initState();
    checkPermissions();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Stack(
      children: [
        widget.child,
        if (isRejected)
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(Icons.location_on_rounded, color: Colors.white, size: 28),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            s.locationNeededTitle,
                            style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.text),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            s.locationNeededBody,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(fontSize: 14, color: AppColors.muted, height: 1.5),
                          ),
                          const SizedBox(height: 20),
                          GradientButton(
                            label: s.openSettings,
                            icon: Icons.settings_rounded,
                            onPressed: openAppSettings,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
