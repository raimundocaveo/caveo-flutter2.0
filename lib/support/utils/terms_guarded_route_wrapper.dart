import 'package:flutter/material.dart';

import '../../features/terms/repositories/terms_repository.dart';
import '../../features/terms/terms_viewmodel.dart';
import '../../features/terms/ui/terms_screen.dart';
import '../../shared/caveo_app.dart';
import 'session_manager.dart';

class TermsGuardedRouteWrapper extends StatefulWidget {
  final Widget child;
  final TermsRepository termsRepository;
  final SessionManagerProtocol sessionManager;
  final bool Function()? canShowTerms;

  const TermsGuardedRouteWrapper({
    super.key,
    required this.child,
    required this.termsRepository,
    required this.sessionManager,
    this.canShowTerms,
  });

  @override
  State<TermsGuardedRouteWrapper> createState() =>
      _TermsGuardedRouteWrapperState();
}

class _TermsGuardedRouteWrapperState extends State<TermsGuardedRouteWrapper>
    with RouteAware {
  late final TermsViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = TermsViewModel(termsRepository: widget.termsRepository);
  }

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
  void didPush() => _checkNavigation();

  @override
  void didPopNext() => _checkNavigation();

  Future<void> _checkNavigation() async {
    if (!mounted) return;

    final route = ModalRoute.of(context);

    final isLogged = widget.sessionManager.hasSession;

    if (route == null || !isLogged) return;

    if (widget.canShowTerms != null && !widget.canShowTerms!()) return;

    await _viewModel.loadCommand.execute();

    final hasUnsignedTerms = _viewModel.terms.isNotEmpty;

    if (hasUnsignedTerms) {
      _redirectToTermsThen(route.settings);
    }
  }

  void _redirectToTermsThen(RouteSettings intendedRoute) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TermsScreen(desiredRoute: intendedRoute),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
