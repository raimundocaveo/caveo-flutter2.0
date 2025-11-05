import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/services/auth_storage.dart';
import '../../features/terms/terms_viewmodel.dart';
import 'routes/auth_routes.dart';
import 'routes/banking_routes.dart';
import 'routes/home_routes.dart';
import 'routes/invoice_routes.dart';
import 'routes/misc_routes.dart';
import 'routes/onboarding_routes.dart';
import 'routes/service_routes.dart';

/// Configuração centralizada do GoRouter
/// Segue os princípios de Clean Architecture definidos em ARQUITETURA.md
class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static final RouteObserver<ModalRoute<dynamic>> routeObserver = RouteObserver<ModalRoute<dynamic>>();

  /// Cria a instância do GoRouter com todas as rotas e guards configuradas
  static GoRouter createRouter({
    required AuthStorage authStorage,
    required TermsViewModel termsViewModel,
  }) {
    return GoRouter(
      navigatorKey: navigatorKey,
      initialLocation: '/splash',
      debugLogDiagnostics: true,
      observers: [routeObserver],
      // Redirect global para verificar autenticação e termos
      redirect: (BuildContext context, GoRouterState state) {
        return null; // Redirecionamento será tratado pelos guards
      },
      routes: [
        // Rotas de autenticação (splash, welcome, login, etc)
        ...AuthRoutes.routes,

        // Rotas de onboarding
        ...OnboardingRoutes.routes,

        // Rotas principais (home, menu, etc)
        ...HomeRoutes.routes,

        // Rotas de serviços
        ...ServiceRoutes.routes,

        // Rotas bancárias
        ...BankingRoutes.routes,

        // Rotas de faturas
        ...InvoiceRoutes.routes,

        // Rotas diversas (NPS, relatórios, etc)
        ...MiscRoutes.routes,
      ],
      errorBuilder: (context, state) {
        return Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  'Rota não encontrada',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text('${state.uri}'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => const HomeRoute().go(context),
                  child: const Text('Voltar ao início'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Método auxiliar para obter o contexto atual
  static BuildContext? get currentContext => navigatorKey.currentContext;

  /// Navega para a tela de login removendo todas as rotas anteriores
  static void redirectToAuthentication() {
    final context = currentContext;
    if (context != null) {
      const LoginRoute().go(context);
    }
  }

  /// Navega para force update
  static void forceUpdate({required bool isRequiredVersion}) {
    final context = currentContext;
    if (context != null && isRequiredVersion) {
      const ForceUpdateRoute().go(context);
    }
  }
}

