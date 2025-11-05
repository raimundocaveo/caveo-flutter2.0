import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../features/connection/di/connection_factory.dart';
import '../../../features/error/error_screen.dart';
import '../../../features/home/home/widgets/home_loading_error_screen.dart';
import '../../../features/home/home_factory.dart';
import '../../../features/menu/menu_factory.dart';
import '../../../features/terms/ui/terms_screen.dart';

part 'home_routes.g.dart';

/// Rotas principais da aplicação (home, menu, termos, etc)
class HomeRoutes {
  static const home = '/home';
  static const homeError = '/home/error';
  static const menu = '/menu';
  static const terms = '/terms';
  static const error = '/error';
  static const connection = '/connection';

  static final routes = [
    ...$appRoutes,
  ];
}

/// Home route - Rota principal da aplicação
@TypedGoRoute<HomeRoute>(path: '/home')
@immutable
class HomeRoute extends GoRouteData with $HomeRoute {
  const HomeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return HomeFactory.home(context);
  }
}

/// Home Error route - Tela de erro de carregamento da home
@TypedGoRoute<HomeErrorRoute>(path: '/home/error')
@immutable
class HomeErrorRoute extends GoRouteData with $HomeErrorRoute {
  const HomeErrorRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const HomeLoadingErrorScreen();
  }
}

/// Menu route - Menu principal
@TypedGoRoute<MenuRoute>(path: '/menu')
@immutable
class MenuRoute extends GoRouteData with $MenuRoute {
  const MenuRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return MenuFactory.menu();
  }
}

/// Terms route - Tela de termos de uso
@TypedGoRoute<TermsRoute>(path: '/terms')
@immutable
class TermsRoute extends GoRouteData with $TermsRoute {
  const TermsRoute({this.from});

  /// Rota de origem (opcional)
  final String? from;

  @override
  Widget build(BuildContext context, GoRouterState state) {
        return TermsScreen(desiredRoute: RouteSettings(name: from));
  }
}

/// Error route - Tela genérica de erro
@TypedGoRoute<ErrorRoute>(path: '/error')
@immutable
class ErrorRoute extends GoRouteData with $ErrorRoute {
  const ErrorRoute({this.title, this.message});

  /// Título da mensagem de erro
  final String? title;

  /// Mensagem de erro detalhada
  final String? message;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const ErrorScreen();
  }
}

/// Connection route - Tela de verificação de conexão
@TypedGoRoute<ConnectionRoute>(path: '/connection')
@immutable
class ConnectionRoute extends GoRouteData with $ConnectionRoute {
  const ConnectionRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ConnectionFactory.connectionState();
}
}
