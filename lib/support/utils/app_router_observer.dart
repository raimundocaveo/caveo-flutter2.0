import 'dart:io';

import 'package:flutter/material.dart';

import '../../features/permissions/ui/viewmodel/permissions_viewmodel.dart';
import '../../features/permissions/ui/widgets/permissions_screen.dart';
import '../../features/terms/terms_viewmodel.dart';
import '../../features/terms/ui/terms_screen.dart';
import 'app_routes.dart';
import 'session_manager.dart';

class AppRouteObserver extends RouteObserver<PageRoute<dynamic>> {
  final TermsViewModel viewModel;
  final SessionManagerProtocol sessionManager;
  final PermissionsViewModel permissionsViewModel;

  bool _isShowingTerms = false;
  String? currentRouteName;

  AppRouteObserver({
    required this.viewModel,
    required this.sessionManager,
    required this.permissionsViewModel,
  });

  @override
  void didPush(Route route, Route? previousRoute) {
    if (route.settings.name != null) {
      currentRouteName = route.settings.name;
    }
    _handleRoute(route);
  }

  void didPopNext(Route route, Route? previousRoute) {
    if (route.settings.name != null) {
      currentRouteName = route.settings.name;
    }
    _handleRoute(route);
  }

  Future<void> _handleRoute(Route route) async {
    if (route is! PageRoute) return;
    if (!sessionManager.hasSession) return;
    if (_isShowingTerms) return;
    if (route.settings.name == AppRoutes.terms) return;

    final locationResult =
        permissionsViewModel.locationPermissionStatus.statusGranted;
    final activityResult =
        permissionsViewModel.activityPermissionStatus.statusGranted;

    final allGranted =
        Platform.isIOS ? (locationResult && activityResult) : locationResult;

    if (!allGranted) {
      if (route.settings.name == AppRoutes.permissions) return;
      route.navigator?.pop();
      await route.navigator?.push(
        MaterialPageRoute(
          settings: const RouteSettings(name: AppRoutes.permissions),
          builder: (_) => const PermissionsScreen(),
        ),
      );
      currentRouteName = AppRoutes.permissions;
      return;
    }

    await viewModel.loadCommand.execute();
    if (viewModel.terms.isEmpty) return;

    _isShowingTerms = true;
    route.navigator?.pop();
    await route.navigator?.push(
      MaterialPageRoute(
        settings: const RouteSettings(name: AppRoutes.terms),
        builder: (_) => TermsScreen(desiredRoute: route.settings),
      ),
    );
    _isShowingTerms = false;
  }
}
