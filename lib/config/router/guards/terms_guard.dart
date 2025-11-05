import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../features/auth/services/auth_storage.dart';
import '../../../features/terms/terms_viewmodel.dart';

/// Guard para verificar se usuário precisa aceitar termos
/// Implementa lógica similar ao TermsGuardedRouteWrapper original
class TermsGuard {
  final AuthStorage authStorage;
  final TermsViewModel termsViewModel;

  TermsGuard({
    required this.authStorage,
    required this.termsViewModel,
  });

  /// Verifica se o usuário precisa aceitar termos
  Future<String?> redirect(BuildContext context, GoRouterState state) async {
    // Não verifica termos em rotas públicas ou na própria rota de termos
    if (_shouldSkipTermsCheck(state.uri.toString())) {
      return null;
    }

    final userResult = await authStorage.getUser();

    // Só verifica termos se usuário estiver autenticado
    if (userResult.isError()) {
      return null;
    }

    await termsViewModel.loadCommand.execute();

    // Se há termos pendentes, redireciona para tela de termos
    if (termsViewModel.terms.isNotEmpty) {
      return '/terms?from=${state.uri}';
    }

    return null; // Permite navegação
  }

  /// Define rotas que não devem verificar termos
  bool _shouldSkipTermsCheck(String path) {
    final skipRoutes = [
      '/splash',
      '/welcome',
      '/login',
      '/login/password',
      '/forgot-password',
      '/reset-password/success',
      '/temporary-password/success',
      '/change-password',
      '/change-password/success',
      '/terms',
      '/force-update',
    ];

    return skipRoutes.any((route) => path.startsWith(route));
  }
}
