import 'dart:io';
import 'package:flutter/material.dart';

import '../../features/permissions/ui/viewmodel/permissions_viewmodel.dart';
import '../../features/permissions/ui/widgets/permissions_screen.dart';
import 'app_routes.dart';
import 'session_manager.dart';

class PermissionsRouterObserver extends RouteObserver<PageRoute<dynamic>> {
  final PermissionsViewModel viewModel;
  final SessionManagerProtocol sessionManager;
  bool _isShowingPermissions = false;

  PermissionsRouterObserver(
      {required this.viewModel, required this.sessionManager});

  Future<void> _handleRoute(Route route) async {
    if (route is! PageRoute) return;
    if (!sessionManager.hasSession) return;

    if (_isShowingPermissions) return;

    if (route.settings.name == AppRoutes.permissions) {
      _isShowingPermissions = true;
      return;
    }

    final hasCompletedPermissions = viewModel.hasPermissions;

    final hasLocationPermission = viewModel.locationPermissionDisabled;
    final hasActivityPermission = viewModel.activityPermissionDisabled;

    final allRequiredPermissionsGranted = Platform.isIOS
        ? (hasLocationPermission && hasActivityPermission)
        : hasLocationPermission;

    if (hasCompletedPermissions && allRequiredPermissionsGranted) return;

    if (allRequiredPermissionsGranted) return;

    _isShowingPermissions = true;

    final intendedRoute = route.settings.name;
    final intendedArguments = route.settings.arguments;

    print('Is coming here');

    WidgetsBinding.instance.addPostFrameCallback((_) {
      route.navigator?.pushReplacement(
        MaterialPageRoute(
          settings: const RouteSettings(name: AppRoutes.permissions),
          builder: (_) => PermissionsScreen(
            returnRoute: intendedRoute,
            returnArguments: intendedArguments,
          ),
        ),
      );
    });
  }

  @override
  void didPush(Route route, Route? previousRoute) {
    _handleRoute(route);
  }

  void didPopNext(Route route, Route? previousRoute) {
    if (previousRoute?.settings.name == AppRoutes.permissions) {
      _isShowingPermissions = false;
    }
    _handleRoute(route);
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    if (route.settings.name == AppRoutes.permissions) {
      _isShowingPermissions = false;
    }
  }
}
