import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../domain/models/permission_model.dart';

class PermissionsViewModel extends ChangeNotifier {
  PermissionsViewModel();

  late final loadCommand = Command0(_loadPermissions);
  late final openSettingsCommand = Command0(_openSettings);

  final List<PermissionModel> permissions = [
    const PermissionModel(
      title: 'Tracking',
      description: 'Tracking permission',
      isGranted: false,
      isRequired: true,
      isOpenSettingsRequired: true,
    ),
    const PermissionModel(
      title: 'Location',
      description: 'Location permission',
      isGranted: false,
      isRequired: true,
      isOpenSettingsRequired: true,
    ),
  ];

  AsyncResult<Unit> _loadPermissions() async {
    final tracking = await _checkTrackingPermission();
    final location = await _checkLocationPermission();

    if (tracking.isError() || location.isError()) {
      return Failure(Exception('Error loading permissions'));
    }

    return const Success(unit);
  }

  AsyncResult<bool> _openSettings() async {
    final next = permissions.firstWhere(
      (p) => !p.isGranted,
      orElse: () => const PermissionModel(
        title: 'none',
        description: '',
        isGranted: true,
        isRequired: false,
        isOpenSettingsRequired: false,
      ),
    );

    switch (next.title) {
      case 'Tracking':
        await AppTrackingTransparency.requestTrackingAuthorization();
        return _checkTrackingPermission();
      case 'Location':
        await Geolocator.openAppSettings();
        return _checkLocationPermission();
      default:
        return Failure(Exception('No permission requires settings'));
    }
  }

  AsyncResult<bool> _checkTrackingPermission() async {
    try {
      final status = await AppTrackingTransparency.trackingAuthorizationStatus;

      if (status == TrackingStatus.authorized) {
        _updatePermission(0, isGranted: true);
        return const Success(true);
      }

      _updatePermission(0, isGranted: false);
      return const Success(false);
    } on Object catch (_) {
      return Failure(Exception('Error checking tracking permission'));
    }
  }

  AsyncResult<bool> _checkLocationPermission() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return Failure(Exception('Location services disabled'));
      }

      final permission = await Geolocator.checkPermission();

      switch (permission) {
        case LocationPermission.always:
        case LocationPermission.whileInUse:
          _updatePermission(1, isGranted: true);
          return const Success(true);

        case LocationPermission.deniedForever:
          _updatePermission(1, isGranted: false, isOpenSettingsRequired: true);
          return const Success(false);

        default:
          final result = await Geolocator.requestPermission();
          final granted = result == LocationPermission.always || result == LocationPermission.whileInUse;
          _updatePermission(1, isGranted: granted);
          return Success(granted);
      }
    } on Object catch (_) {
      return Failure(Exception('Error checking location permission'));
    }
  }

  void _updatePermission(int index, {required bool isGranted, bool isOpenSettingsRequired = false}) {
    permissions[index] = permissions[index].copyWith(
      isGranted: isGranted,
      isOpenSettingsRequired: isOpenSettingsRequired,
    );
    notifyListeners();
  }
}
