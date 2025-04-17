import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/v2/onboarding/ui/onboarding_screen.dart';

final goRouterNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
  navigatorKey: goRouterNavigatorKey,
  routes: <RouteBase>[
    GoRoute(
      path: '/onboarding',
      builder: (BuildContext context, GoRouterState state) {
        return const OnboardingScreen();
      },
    ),
  ],
);
