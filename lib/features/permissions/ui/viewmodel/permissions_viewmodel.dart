import 'dart:io';

import 'package:flutter/material.dart';
import 'package:result_dart/result_dart.dart';

import '../../domain/repository/get_activity_permission_repository.dart';
import '../../domain/repository/get_location_permission_repository.dart';

class PermissionsViewModel extends ChangeNotifier {
  final GetLocationPermissionRepository locationRepository;
  final GetActivityPermissionRepository activityRepository;
  bool locationPermissionDisabled = false;
  bool activityPermissionDisabled = false;
  bool hasPermissions = false;

  PermissionsViewModel({
    required this.locationRepository,
    required this.activityRepository,
  }) {
    getLocationPermission();
    if (Platform.isIOS) {
      getActivityPermission();
    }
  }

  void setHasPermissionsToTrue() {
    hasPermissions = true;
    notifyListeners();
  }

  AsyncResult<bool> getLocationPermission() async {
    return await locationRepository.getLocationPermission().fold(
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
    return await activityRepository.getActivityPermission().fold(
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
