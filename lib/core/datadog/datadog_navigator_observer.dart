import 'package:flutter/material.dart';
import 'datadog_manager.dart';

class DatadogNavigatorObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final routeName = route.settings.name ?? route.runtimeType.toString();
    DatadogManager.instance.startView(routeName);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final routeName = route.settings.name ?? route.runtimeType.toString();
    DatadogManager.instance.stopView(routeName);
  }
}
