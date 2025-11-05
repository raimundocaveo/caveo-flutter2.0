import 'package:flutter/material.dart';

extension RouterModalTransitionExtension on BuildContext {
  PageRouteBuilder<T> createPageUpTransition<T extends Object?>(Widget screen) {
    return PageRouteBuilder<T>(
      pageBuilder: (context, animation, secondaryAnimation) => screen,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        final tween =
            Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        final offsetAnimation = animation.drive(tween);

        return SlideTransition(
          position: offsetAnimation,
          child: child,
        );
      },
    );
  }
}

/// Extensão deprecada - use GoRouter ao invés de rotas nomeadas antigas
@Deprecated('Use GoRouter context.push() com transições customizadas')
extension RouterModalTransitionExtensionWithName on BuildContext {
  PageRouteBuilder<T> createPageUpTransitionByName<T extends Object?>(
      String routeName) {
    // Esta funcionalidade não é mais suportada com GoRouter
    // Use context.push() diretamente ao invés disso
    throw UnsupportedError(
      'createPageUpTransitionByName está deprecado. '
      'Use context.push() do GoRouter com transições customizadas.',
    );
  }
}
