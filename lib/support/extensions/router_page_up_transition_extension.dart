import 'package:flutter/material.dart';

import '../utils/mobile_router.dart';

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

extension RouterModalTransitionExtensionWithName on BuildContext {
  PageRouteBuilder<T> createPageUpTransitionByName<T extends Object?>(
      String routeName) {
    final builder = ModalRoute.of(this)?.settings.name == routeName
        ? null
        : MobileRouter.routes[routeName];

    if (builder == null) {
      throw ArgumentError('Rota $routeName não encontrada');
    }

    return PageRouteBuilder<T>(
      settings: RouteSettings(name: routeName),
      pageBuilder: (context, animation, secondaryAnimation) => builder(context),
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
