import 'package:flutter/material.dart';

import '../screens/home/main_view.dart';
import '../screens/menu/profile_page.dart';
import '../screens/splash/splash.dart';
import '../screens/tributos/tributo_review.dart';

class AppRoutes {
  static const home = '/home';
  static const login = '/login';
  static const menu = '/menu';
  static const splash = '/splash';

  static Map<String, Widget Function(BuildContext)> routes = {
    '/home': (_) => const MainView(),
    '/tributo': (_) =>  TributoReview(),
    '/servico': (_) =>  const MainView(),
    '/splash': (_) =>  Splash(),
    '/menu': (_) =>  ProfilePage(),

  };

  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
}
