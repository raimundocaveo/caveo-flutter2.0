import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../config/router/app_router.dart';

/// Classe de compatibilidade para manter a API antiga do MobileRouter
/// enquanto usamos o GoRouter internamente.
/// 
/// Esta classe será deprecada gradualmente conforme as chamadas
/// forem migradas para usar context.go() e context.push() diretamente.
class MobileRouter {
  MobileRouter._();

  /// NavigatorKey global - agora aponta para o GoRouter
  static final navigatorKey = AppRouter.navigatorKey;

  /// Rota inicial do aplicativo
  static const String initialRoute = '/splash';

  /// Predicado para remover todas as rotas
  static final removeAllPredicate = ((Route route) => false);

  /// Método legado - use context.go('/login') ao invés disso
  @Deprecated('Use context.go(\'/login\') do GoRouter')
  static void redirectToAuthentication() {
    AppRouter.redirectToAuthentication();
  }

  /// Método legado - use context.go('/login') ao invés disso
  @Deprecated('Use context.go(\'/login\') do GoRouter')
  static Future<void> asyncRedirectToAuthentication() async {
    AppRouter.redirectToAuthentication();
  }

  /// Método legado - use context.pushNamed() ao invés disso
  @Deprecated('Use context.pushNamed() do GoRouter')
  static void pushNamed(String route, {Object? arguments}) {
    final context = AppRouter.currentContext;
    if (context != null) {
      // Tenta converter a rota antiga para a nova estrutura
      final newRoute = _convertLegacyRoute(route);
      
      // Usa context.go() ou context.push() dependendo do caso
      if (arguments != null) {
        // Para rotas com argumentos, usa push com extra
        context.push(newRoute, extra: arguments);
      } else {
        // Para rotas simples, usa push
        context.push(newRoute);
      }
    }
  }

  /// Método legado - use AppRouter.forceUpdate() ao invés disso
  @Deprecated('Use AppRouter.forceUpdate() diretamente')
  static void forceUpdate({required bool isRequiredVersion}) {
    AppRouter.forceUpdate(isRequiredVersion: isRequiredVersion);
  }

  /// Converte rotas legadas para o novo formato do GoRouter
  static String _convertLegacyRoute(String legacyRoute) {
    // Mapeamento de rotas legadas para novas
    final routeMap = {
      'home/error': '/home/error',
      '/login': '/login',
      '/login/password': '/login/password',
      '/forgot-password': '/forgot-password',
      '/reset-password/success': '/reset-password/success',
      '/temporary-password/success': '/temporary-password/success',
      '/change-password': '/change-password',
      '/change-password/success': '/change-password/success',
      '/splash': '/splash',
      '/welcome': '/welcome',
      '/onboarding': '/onboarding',
      '/terms': '/terms',
      'invoice': '/invoice',
      'invoice/value': '/invoice/value',
      'invoice/description': '/invoice/description',
      'invoice/review': '/invoice/review',
      'invoice/issue-date': '/invoice/issue-date',
      'invoice/detail': '/invoice/detail',
      'invoice/edit/review': '/invoice/edit/review',
      'invoice/duplicate/review': '/invoice/duplicate/review',
      'payer': '/payer',
      'business/payer': '/business/payer',
      'business/payer/resume': '/business/payer/resume',
      'business/payer/email': '/business/payer/email',
      'business/payer/feedback': '/business/payer/feedback',
      'personal/payer/data': '/personal/payer/data',
      'personal/payer/address': '/personal/payer/address',
      'personal/payer/resume': '/personal/payer/resume',
      'personal/payer/feedback': '/personal/payer/feedback',
      'service/provision/city': '/service/provision/city',
      'service/provision/cities/allowed': '/service/provision/cities/allowed',
      'error': '/error',
    };

    return routeMap[legacyRoute] ?? legacyRoute;
  }
}
