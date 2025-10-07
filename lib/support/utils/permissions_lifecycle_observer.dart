import 'dart:io';
import 'package:flutter/widgets.dart';
import '../../../features/permissions/ui/viewmodel/permissions_viewmodel.dart';
import '../utils/app_routes.dart';
import '../utils/session_manager.dart';

class PermissionsLifecycleObserver extends StatefulWidget {
  final Widget child;
  final PermissionsViewModel viewModel;
  final SessionManagerProtocol sessionManager;

  const PermissionsLifecycleObserver({
    super.key,
    required this.child,
    required this.viewModel,
    required this.sessionManager,
  });

  @override
  State<PermissionsLifecycleObserver> createState() =>
      _PermissionsLifecycleObserverState();
}

class _PermissionsLifecycleObserverState
    extends State<PermissionsLifecycleObserver> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkPermissions();
    }
  }

  Future<void> _checkPermissions() async {
    final locationResult = await widget.viewModel.getLocationPermission();
    final activityResult = await widget.viewModel.getActivityPermission();

    final hasLocationPermission = locationResult.fold(
      (success) => success,
      (failure) => false,
    );
    final hasActivityPermission = activityResult.fold(
      (success) => success,
      (failure) => false,
    );
    final allRequiredPermissionsGranted = Platform.isIOS
        ? (hasLocationPermission && hasActivityPermission)
        : hasLocationPermission;

    if (!mounted) return;

    if (!allRequiredPermissionsGranted && widget.sessionManager.hasSession) {
      await Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.permissions,
        (_) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
