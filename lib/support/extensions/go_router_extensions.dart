import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Extensões úteis para navegação com GoRouter
/// Facilita a migração do Navigator tradicional para GoRouter
extension NavigationExtensions on BuildContext {
  /// Navega para uma rota substituindo a atual
  /// Equivalente a Navigator.pushReplacement()
  void goReplacement(String location, {Object? extra}) {
    go(location, extra: extra);
  }

  /// Navega para uma rota e remove todas as anteriores
  /// Equivalente a Navigator.pushNamedAndRemoveUntil(route, (route) => false)
  void goAndRemoveUntil(String location, {Object? extra}) {
    while (canPop()) {
      pop();
    }
    go(location, extra: extra);
  }

  /// Volta para a rota anterior
  /// Equivalente a Navigator.pop()
  void goBack([Object? result]) {
    if (canPop()) {
      pop(result);
    }
  }

  /// Navega para uma rota nomeada com argumentos
  /// Equivalente a Navigator.pushNamed()
  Future<T?> pushRoute<T>(String name, {Object? extra}) {
    return pushNamed(name, extra: extra);
  }

  /// Navega para uma rota substituindo a atual
  /// Equivalente a Navigator.pushReplacementNamed()
  void pushReplacementRoute(String name, {Object? extra}) {
    pushReplacementNamed(name, extra: extra);
  }
}

/// Helper para criar MaterialPageRoute de forma mais limpa
class AppRoute {
  /// Cria uma rota com transição padrão
  static Route<T> create<T>(Widget page) {
    return MaterialPageRoute<T>(builder: (_) => page);
  }

  /// Cria uma rota sem animação
  static Route<T> createWithoutAnimation<T>(Widget page) {
    return PageRouteBuilder<T>(
      pageBuilder: (_, __, ___) => page,
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
    );
  }

  /// Cria uma rota com fade transition
  static Route<T> createWithFade<T>(Widget page) {
    return PageRouteBuilder<T>(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }
}

/// Guia de migração de Navigator para GoRouter
/// 
/// Navigator -> GoRouter
/// ----------------------
/// 
/// Navigator.push() -> context.push('/route')
/// Navigator.pop() -> context.pop()
/// Navigator.pushNamed() -> context.pushNamed('routeName')
/// Navigator.pushReplacement() -> context.pushReplacement('/route')
/// Navigator.pushReplacementNamed() -> context.pushReplacementNamed('routeName')
/// Navigator.pushNamedAndRemoveUntil() -> context.goAndRemoveUntil('/route')
/// Navigator.popUntil() -> while(context.canPop()) context.pop()
/// 
/// Passagem de argumentos:
/// ----------------------
/// 
/// Antes (Navigator):
/// Navigator.pushNamed(context, '/route', arguments: myData)
/// 
/// Depois (GoRouter):
/// context.pushNamed('routeName', extra: myData)
/// 
/// Query parameters:
/// ----------------------
/// 
/// Antes:
/// Navigator.pushNamed(context, '/route?param=value')
/// 
/// Depois:
/// context.push('/route?param=value')
/// // Ou
/// context.go('/route', queryParameters: {'param': 'value'})
/// 
/// Path parameters:
/// ----------------------
/// 
/// Rota definida como: '/user/:id'
/// Navegação: context.go('/user/123')
/// Acesso na tela: state.pathParameters['id']

