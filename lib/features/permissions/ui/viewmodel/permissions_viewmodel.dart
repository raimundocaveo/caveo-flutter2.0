import 'dart:io';

import 'package:flutter/material.dart';
import 'package:result_dart/result_dart.dart';

import '../../data/repository/get_activity_permission_repository.dart';
import '../../data/repository/get_activity_permission_status_repository.dart';
import '../../data/repository/get_location_permission_repository.dart';
import '../../data/repository/get_location_permission_status_repository.dart';

class PermissionsViewModel extends ChangeNotifier {
  final GetLocationPermissionRepository locationRepository;
  final GetLocationPermissionStatusRepository locationsStatusRepository;
  final GetActivityPermissionStatusRepository activityStatusRepository;
  final GetActivityPermissionRepository activityRepository;
  bool locationPermissionDisabled = false;
  bool activityPermissionDisabled = false;
  bool hasPermissions = false;

  PermissionsViewModel({
    required this.locationRepository,
    required this.locationsStatusRepository,
    required this.activityStatusRepository,
    required this.activityRepository,
  }) {
    getLocationPermissionStatus();
    if (Platform.isIOS) {
      getActivityPermissionStatus();
    }
  }

  void setHasPermissionsToTrue() {
    hasPermissions = true;
    notifyListeners();
  }

  AsyncResult<bool> getLocationPermissionStatus() {
    return locationsStatusRepository.getLocationPermissionStatus().fold(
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

  AsyncResult<bool> getActivityPermissionStatus() {
    return activityStatusRepository.getActivityPermissionStatus().fold(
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
