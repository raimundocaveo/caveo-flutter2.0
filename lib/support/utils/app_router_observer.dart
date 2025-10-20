
import 'package:flutter/material.dart';

import '../../features/auth/services/auth_storage.dart';
import '../../features/terms/terms_viewmodel.dart';
import '../../features/terms/ui/terms_screen.dart';
import 'app_routes.dart';

class AppRouteObserver extends RouteObserver<PageRoute<dynamic>> {
  final TermsViewModel termsViewModel;
  final AuthStorage authStorage;

  String? currentRouteName;

  AppRouteObserver({
    required this.termsViewModel,
    required this.authStorage,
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

    final userResult = await authStorage.getUser();

    if (userResult.isError()) return;
    
    if (route.settings.name == AppRoutes.terms) return;

    await termsViewModel.loadCommand.execute();

    if (termsViewModel.terms.isEmpty) return;

    await route.navigator?.push(
      MaterialPageRoute(
        settings: const RouteSettings(name: AppRoutes.terms),
        builder: (_) => TermsScreen(desiredRoute: route.settings),
      ),
    );
  }
}
