import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../features/auth/services/auth_storage.dart';

/// Guard para proteger rotas que requerem autenticação
/// Segue o padrão de separação de responsabilidades definido em ARQUITETURA.md
class AuthGuard {
  final AuthStorage authStorage;

  AuthGuard({required this.authStorage});

  /// Verifica se o usuário está autenticado
  Future<String?> redirect(BuildContext context, GoRouterState state) async {
    final userResult = await authStorage.getUser();

    // Se não está autenticado e não está indo para uma rota pública
    if (userResult.isError() && !_isPublicRoute(state.uri.toString())) {
      return '/login';
    }

    return null; // Permite navegação
  }

  /// Define quais rotas são públicas (não requerem autenticação)
  bool _isPublicRoute(String path) {
    final publicRoutes = [
      '/splash',
      '/welcome',
      '/login',
      '/login/password',
      '/forgot-password',
      '/reset-password/success',
      '/temporary-password/success',
      '/change-password',
      '/change-password/success',
      '/force-update',
    ];

    return publicRoutes.any((route) => path.startsWith(route));
  }
}

