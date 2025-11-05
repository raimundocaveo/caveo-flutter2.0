import 'package:flutter/material.dart';

import '../../config/router/app_router.dart';
import '../../features/auth/services/auth_storage.dart';
import '../../features/terms/repositories/terms_repository.dart';
import '../../features/terms/terms_viewmodel.dart';
import '../../features/terms/ui/terms_screen.dart';

class TermsGuardedRouteWrapper extends StatefulWidget {
  final Widget child;
  final TermsRepository termsRepository;
  final AuthStorage authStorage;
  final bool Function()? canShowTerms;

  const TermsGuardedRouteWrapper({
    super.key,
    required this.child,
    required this.termsRepository,
    required this.authStorage,
    this.canShowTerms,
  });

  @override
  State<TermsGuardedRouteWrapper> createState() =>
      _TermsGuardedRouteWrapperState();
}

class _TermsGuardedRouteWrapperState extends State<TermsGuardedRouteWrapper> with RouteAware {
  late final TermsViewModel _viewModel;

  bool _hasCheckedTerms = false;

  @override
  void initState() {
    super.initState();
    _viewModel = TermsViewModel(termsRepository: widget.termsRepository);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    AppRouter.routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void dispose() {
    AppRouter.routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPush() => _checkNavigation();

  @override
  void didPopNext() => _checkNavigation();

  Future<void> _checkNavigation() async {
    if (!mounted) return;

    final route = ModalRoute.of(context);

    final userResult = await widget.authStorage.getUser();

    final isLogged = userResult.isSuccess();

    if (!isLogged) return;

    if (route == null || !isLogged) return;

    if (widget.canShowTerms != null && !widget.canShowTerms!()) return;

    if (route.settings.name == '/terms') return;
  
    if (_hasCheckedTerms && _viewModel.terms.isEmpty) return;

    await _viewModel.loadCommand.execute();

    if (!mounted) return;

    final hasUnsignedTerms = _viewModel.terms.isNotEmpty;
    
    _hasCheckedTerms = true;

    if (!hasUnsignedTerms) {
      return;
    }

   await Navigator.push(context, 
      MaterialPageRoute(
        builder: (_) => TermsScreen(desiredRoute: route.settings),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
