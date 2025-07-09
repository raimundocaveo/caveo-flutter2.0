import 'package:flutter/material.dart';

typedef Condition = bool;
typedef PageBuilder = Widget Function(BuildContext);

enum NavigationType {
  pushReplacement,
  push,
}

class NavigationStep {
  final Condition condition;
  final PageBuilder fallbackPageBuilder;
  final NavigationType navigationType;

  const NavigationStep({
    required this.condition,
    required this.fallbackPageBuilder,
    this.navigationType = NavigationType.pushReplacement,
  });
}

class LastNavigationStep {
  final Condition condition;
  final PageBuilder pageBuilder;
  final PageBuilder fallbackPageBuilder;
  final NavigationType navigationType;

  const LastNavigationStep({
    required this.condition,
    required this.pageBuilder,
    required this.fallbackPageBuilder,
    this.navigationType = NavigationType.pushReplacement,
  });
}

class ConditionalNavigationPipe {
  final BuildContext context;
  final List<NavigationStep> steps;
  final LastNavigationStep lastStep;

  ConditionalNavigationPipe({
    required this.context,
    required this.steps,
    required this.lastStep,
  });

  Future<void> start() async {
    for (final step in steps) {
      if (!context.mounted) return;

      final passed = step.condition;

      if (!passed) {
        await _navigate(step.fallbackPageBuilder, step.navigationType);
        return;
      }
    }

    if (!context.mounted) return;

    if (lastStep.condition) {
      await _navigate(lastStep.pageBuilder, lastStep.navigationType);
      return;
    }

    await _navigate(lastStep.fallbackPageBuilder, lastStep.navigationType);
  }

  Future<void> _navigate(PageBuilder builder, NavigationType type) {
    final route = MaterialPageRoute(builder: builder);

    final navigator = Navigator.of(context);

    if (type == NavigationType.push) {
      return navigator.push(route);
    }

    return navigator.pushReplacement(route);
  }
}
