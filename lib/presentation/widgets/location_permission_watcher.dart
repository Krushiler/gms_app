import 'dart:ui';

import 'package:flutter/material.dart';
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
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Center(
                child: Dialog(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 16,
                      children: [
                        Text('Для работы приложения необходимо разрешить доступ к местоположению'),
                        ElevatedButton(
                          onPressed: () {
                            openAppSettings();
                          },
                          child: Text('Перейти в настройки'),
                        ),
                      ],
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
