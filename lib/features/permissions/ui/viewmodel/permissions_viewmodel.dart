import 'dart:io';

import 'package:flutter/material.dart';

import '../../domain/entity/permission_status_entity.dart';
import '../../domain/use_cases/get_activity_permission_status_use_case.dart';
import '../../domain/use_cases/get_activity_permission_use_case.dart';

class PermissionsViewModel extends ChangeNotifier {
  final GetActivityPermissionUseCase activityUseCase;
  final GetActivityPermissionStatusUseCase activityStatusUseCase;

  late PermissionEntity activityPermissionStatus;
  bool isPermissionsScreenActive = false;

  bool hasPermissions = false;

  PermissionsViewModel({
    required this.activityUseCase,
    required this.activityStatusUseCase,
  }) {
    checkExistingPermissions();
  }

  void setHasPermissionsToTrue() {
    hasPermissions = true;
    notifyListeners();
  }

  Future<void> checkExistingPermissions() async {    
    if (Platform.isIOS) {
      await checkActivityPermissionStatus();
    }
  }

  Future<void> checkActivityPermissionStatus() async {
    final status = await activityStatusUseCase.getActivityPermissionStatus();
    activityPermissionStatus = status;
    notifyListeners();
  }

  Future<void> requestPermission(PermissionType type) async {
    if (type == PermissionType.activity) {
      await getActivityPermission();
    }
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
