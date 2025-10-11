import 'dart:io';

import 'package:flutter/material.dart';

import '../../domain/entity/permission_status_entity.dart';
import '../../domain/use_cases/get_activity_permission_status_use_case.dart';
import '../../domain/use_cases/get_activity_permission_use_case.dart';
import '../../domain/use_cases/get_location_permission_status_use_case.dart';
import '../../domain/use_cases/get_location_permission_use_case.dart';

class PermissionsViewModel extends ChangeNotifier {
  final GetLocationPermissionUseCase locationUseCase;
  final GetActivityPermissionUseCase activityUseCase;
  final GetLocationPermissionStatusUseCase locationStatusUseCase;
  final GetActivityPermissionStatusUseCase activityStatusUseCase;

  late PermissionEntity locationPermissionStatus;
  late PermissionEntity activityPermissionStatus;
  bool isPermissionsScreenActive = false;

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
    await checkLocationPermissionStatus();
    
    if (Platform.isIOS) {
      await checkActivityPermissionStatus();
    }
  }

  Future<void> checkLocationPermissionStatus() async {
    final status = await locationStatusUseCase.getLocationPermissionStatus();
    locationPermissionStatus = status;
    notifyListeners();
  }

  Future<void> checkActivityPermissionStatus() async {
    final status = await activityStatusUseCase.getActivityPermissionStatus();
    activityPermissionStatus = status;
    notifyListeners();
  }

  Future<void> requestPermission(PermissionType type) async {
    if (type == PermissionType.location) {
      await getLocationPermission();
    } else {
      await getActivityPermission();
    }
  }

  Future<bool> getLocationPermission() async {
    final result = await locationUseCase.getLocationPermission();
    locationPermissionStatus = PermissionEntity(
      type: PermissionType.location,
      statusPermanentlyDenied: false,
      statusGranted: result,
    );
    notifyListeners();
    return result;
  }

  Future<bool> getActivityPermission() async {
    final result = await activityUseCase.getActivityPermission();
    activityPermissionStatus = PermissionEntity(
      type: PermissionType.activity,
      statusPermanentlyDenied: false,
      statusGranted: result,
    );
    notifyListeners();
    return result;
  }
}
