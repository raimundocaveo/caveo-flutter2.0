import 'dart:io';

import 'package:flutter/material.dart';

import '../../features/permissions/ui/viewmodel/permissions_viewmodel.dart';
import '../../features/permissions/ui/widgets/permissions_screen.dart';
import '../../shared/caveo_app.dart';
import 'session_manager.dart';

class PermissionsGuardedRouteWrapper extends StatefulWidget {
  final Widget child;
  final PermissionsViewModel viewModel;
  final SessionManagerProtocol sessionManager;

  const PermissionsGuardedRouteWrapper({
    super.key,
    required this.child,
    required this.viewModel,
    required this.sessionManager,
  });

  @override
  State<PermissionsGuardedRouteWrapper> createState() =>
      _PermissionsGuardedRouteWrapperState();
}

class _PermissionsGuardedRouteWrapperState
    extends State<PermissionsGuardedRouteWrapper> with RouteAware {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPush() => _checkPermissions();

  @override
  void didPopNext() => _checkPermissions();

  Future<void> _checkPermissions() async {
    if (!mounted) return;

    final route = ModalRoute.of(context);
    final isLogged = widget.sessionManager.hasSession;

    if (route == null || !isLogged) return;

    final hasCompletedPermissions = widget.viewModel.hasPermissions;
    final hasLocationPermission = widget.viewModel.locationPermissionDisabled;
    final hasActivityPermission = widget.viewModel.activityPermissionDisabled;

    final allRequiredPermissionsGranted = Platform.isIOS
        ? (hasLocationPermission && hasActivityPermission)
        : hasLocationPermission;

    if (hasCompletedPermissions && allRequiredPermissionsGranted) return;
    if (allRequiredPermissionsGranted) return;

    _redirectToPermissions(route.settings);
  }

  void _redirectToPermissions(RouteSettings intendedRoute) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PermissionsScreen(
          returnRoute: intendedRoute.name,
          returnArguments: intendedRoute.arguments,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
