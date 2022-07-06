import 'package:flutter/widgets.dart';

import '../../features/splash/splash_factory.dart';
import '../../shared/screens/home/main_view.dart';
import '../../shared/screens/menu/profile_page.dart';
import '../../shared/screens/tributos/tributo_review.dart';

class MobileRouter {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  static const String initialRoute = SplashViewController.route;
  static final Map<String, WidgetBuilder> routes = {
    SplashViewController.route: (_) => SplashFactory.splash(),
    // TODO(Tiburcio): Refactor legacy routes
    '/menu': (_) => const ProfilePage(),
    '/home': (_) => const MainView(),
    '/tributo': (_) => TributoReview(),
    '/servico': (_) => const MainView(),
  };
}
