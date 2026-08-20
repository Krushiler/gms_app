import 'dart:ui';

import 'package:flutter/material.dart';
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

  Future<void> checkLocationPermissionWhenInUse() async {
    final value = await Permission.locationWhenInUse.status;
    if (value.isGranted) {
      widget.onPermissionGrantedWhenInUse();
    } else if (value.isPermanentlyDenied) {
      setState(() {
        isRejected = true;
      });
    } else {
      final result = await Permission.locationWhenInUse.request();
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
    final value = await Permission.locationAlways.status;
    if (value.isGranted) {
      widget.onPermissionGrantedAlways();
    } else if (value.isPermanentlyDenied) {
      setState(() {
        isRejected = true;
      });
    } else {
      final result = await Permission.locationAlways.request();
      if (result.isGranted) {
        widget.onPermissionGrantedAlways();
      } else {
        setState(() {
          isRejected = true;
        });
      }
    }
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
                            'Location needed',
                            style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.text),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Allow location access so friends can find you and you can see them on the map.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(fontSize: 14, color: AppColors.muted, height: 1.5),
                          ),
                          const SizedBox(height: 20),
                          GradientButton(
                            label: 'Open Settings',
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
