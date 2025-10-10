import 'package:flutter/material.dart';

import '../../features/auth/services/auth_storage.dart';
import '../../features/terms/terms_viewmodel.dart';
import '../../features/terms/ui/terms_screen.dart';

class TermsRouteObserver extends RouteObserver<PageRoute<dynamic>> {
  final TermsViewModel viewModel;
  bool _isShowingTerms = false;
  final AuthStorage authStorage;

  TermsRouteObserver({
    required this.viewModel,
    required this.authStorage,
  });

  @override
  void didPush(Route route, Route? previousRoute) {
    _handleRoute(route);
  }

  void didPopNext(Route route, Route? previousRoute) {
    _handleRoute(route);
  }

  Future<void> _handleRoute(Route route) async {
    if (route is! PageRoute) return;

    final user = await authStorage.getUser();

    if (user.isError()) return;

    if (_isShowingTerms) return;
    if (route.settings.name == '/terms') return;

    await viewModel.loadCommand.execute();

    final hasUnsignedTerms = viewModel.terms.isNotEmpty;

    if (!hasUnsignedTerms) return;

    _isShowingTerms = true;

    route.navigator?.pop();

    await route.navigator?.push(
      MaterialPageRoute(
        settings: const RouteSettings(name: '/terms'),
        builder: (_) => TermsScreen(desiredRoute: route.settings),
      ),
    );

    _isShowingTerms = false;
  }
}
