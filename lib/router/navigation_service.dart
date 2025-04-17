import 'package:go_router/go_router.dart';

import 'router_config.dart';

class NavigationService {
  static void go(String path) {
    return goRouterNavigatorKey.currentState?.context.go(path);
  }

  static Future<Object?> push(String path) async {
    return await goRouterNavigatorKey.currentState?.context.push(path);
  }
}
