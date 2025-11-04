import 'package:flutter/material.dart';
import 'survicate_service.dart';

/// Observer automático de rotas para o Survicate
///
/// Este RouteObserver rastreia automaticamente todas as navegações
/// do app e notifica o Survicate, eliminando a necessidade de
/// chamadas manuais de enterScreen/leaveScreen em cada tela.
///
/// ## Uso
///
/// 1. Registre o observer no MaterialApp:
///
/// ```dart
/// MaterialApp(
///   navigatorObservers: [
///     SurvicateRouteObserver.instance,
///   ],
///   // ...
/// )
/// ```
///
/// 2. Remova todas as chamadas manuais de enterScreen/leaveScreen
///
/// ✅ BENEFÍCIOS:
/// - Elimina código duplicado em todas as telas
/// - Rastreamento automático e consistente
/// - Sem overhead de chamadas manuais
/// - Princípio DRY aplicado
///
class SurvicateRouteObserver extends RouteObserver<ModalRoute<dynamic>> {
  SurvicateRouteObserver._();

  static final instance = SurvicateRouteObserver._();

  /// Flag para controlar se o observer está ativo
  static bool _isEnabled = true;

  /// Habilita o observer
  static void enable() {
    _isEnabled = true;
  }

  /// Desabilita o observer (útil para testes)
  static void disable() {
    _isEnabled = false;
  }

  /// Extrai o nome da tela de uma rota
  String? _getScreenName(Route<dynamic>? route) {
    if (route == null) return null;

    // Tenta pegar nome da rota
    final routeName = route.settings.name;
    if (routeName != null && routeName.isNotEmpty && routeName != '/') {
      // Remove '/' inicial e converte para formato legível
      // Ex: '/welcome' -> 'WelcomeScreen'
      return _formatScreenName(routeName);
    }

    // Fallback: tenta extrair o nome do widget da rota
    if (route is PageRoute) {
      // Usa toString() e extrai o nome do widget entre aspas
      // Ex: "MaterialPageRoute<dynamic>(RouteSettings("invoice/review", null), animation: ...)"
      final routeString = route.toString();
      final settingsMatch = RegExp(r'RouteSettings\("([^"]+)"').firstMatch(routeString);
      if (settingsMatch != null) {
        final extractedName = settingsMatch.group(1);
        if (extractedName != null && extractedName.isNotEmpty) {
          return _formatScreenName(extractedName);
        }
      }
    }

    // Último fallback: usa nome da classe da rota
    return route.runtimeType.toString();
  }

  /// Formata nome da rota para nome de tela
  /// Ex: '/welcome' -> 'WelcomeScreen'
  String _formatScreenName(String routeName) {
    // Remove '/' inicial
    final name = routeName.startsWith('/') ? routeName.substring(1) : routeName;

    // Se já termina com 'Screen', retorna
    if (name.endsWith('Screen')) return name;

    // Converte kebab-case ou snake_case para PascalCase
    // Ex: 'user-profile' -> 'UserProfile'
    final parts = name.split(RegExp(r'[-_/]'));
    final formatted = parts
        .map(
          (part) => part.isEmpty
              ? ''
              : part[0].toUpperCase() + part.substring(1).toLowerCase(),
        )
        .join();

    return '${formatted}Screen';
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);

    if (!_isEnabled) return;

    final screenName = _getScreenName(route);
    if (screenName != null) {
      SurvicateService.enterScreen(screenName);
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);

    if (!_isEnabled) return;

    final screenName = _getScreenName(route);
    if (screenName != null) {
      SurvicateService.leaveScreen(screenName);
    }
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);

    if (!_isEnabled) return;

    final oldScreenName = _getScreenName(oldRoute);
    final newScreenName = _getScreenName(newRoute);

    if (oldScreenName != null) {
      SurvicateService.leaveScreen(oldScreenName);
    }

    if (newScreenName != null) {
      SurvicateService.enterScreen(newScreenName);
    }
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);

    if (!_isEnabled) return;

    final screenName = _getScreenName(route);
    if (screenName != null) {
      SurvicateService.leaveScreen(screenName);
    }
  }
}
