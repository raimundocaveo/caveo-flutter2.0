import 'dart:io';

import 'package:flutter/material.dart';
import 'package:result_dart/result_dart.dart';

import '../../domain/use_cases/get_activity_permission_status_use_case.dart';
import '../../domain/use_cases/get_activity_permission_use_case.dart';
import '../../domain/use_cases/get_location_permission_status_use_case.dart';
import '../../domain/use_cases/get_location_permission_use_case.dart';

class PermissionsViewModel extends ChangeNotifier {
  final GetLocationPermissionUseCase locationUseCase;
  final GetActivityPermissionUseCase activityUseCase;
  final GetLocationPermissionStatusUseCase locationStatusUseCase;
  final GetActivityPermissionStatusUseCase activityStatusUseCase;

  bool locationPermissionDisabled = false;
  bool activityPermissionDisabled = false;
  bool hasPermissions = false;

  PermissionsViewModel({
    required this.locationUseCase,
    required this.activityUseCase,
    required this.locationStatusUseCase,
    required this.activityStatusUseCase,
  }) {
    checkExistingPermissions();
  }

  void setHasPermissionsToTrue() {
    hasPermissions = true;
    notifyListeners();
  }

  Future<void> checkExistingPermissions() async {
    await _checkLocationPermissionStatus();
    if (Platform.isIOS) {
      await _checkActivityPermissionStatus();
    }
  }

  Future<void> _checkLocationPermissionStatus() async {
    final status = await locationStatusUseCase.getLocationPermissionStatus();
    locationPermissionDisabled = status;
    notifyListeners();
  }

  Future<void> _checkActivityPermissionStatus() async {
    final status = await activityStatusUseCase.getActivityPermissionStatus();
    activityPermissionDisabled = status;
    notifyListeners();
  }

  AsyncResult<bool> getLocationPermission() async {
    return await locationUseCase.getLocationPermission().fold(
      (success) {
        locationPermissionDisabled = true;
        notifyListeners();
        return const Success(true);
      },
      (failure) {
        locationPermissionDisabled = false;
        notifyListeners();
        return Failure(failure);
      },
    );
  }

  AsyncResult<bool> getActivityPermission() async {
    return await activityUseCase.getActivityPermission().fold(
      (success) {
        activityPermissionDisabled = true;
        notifyListeners();
        return const Success(true);
      },
      (failure) {
        activityPermissionDisabled = false;
        notifyListeners();
        return Failure(failure);
      },
    );
  }
}
