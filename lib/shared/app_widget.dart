import 'package:caveo/shared/utils/app_text_styles.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_analytics/observer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'routes/app_routes.dart';
import 'screens/auth/login.dart';
import 'screens/main_view.dart';
import 'screens/onboarding.dart';
import 'screens/profile/profile_page.dart';
import 'screens/splash.dart';
import 'services/auth_service.dart';
import 'services/storage_service.dart';

class CaveoApp extends StatelessWidget {
  static FirebaseAnalytics analytics = FirebaseAnalytics();
  static FirebaseAnalyticsObserver observer = FirebaseAnalyticsObserver(analytics: analytics);


  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final TextTheme textTheme = theme.textTheme.copyWith(
      headline5: theme.textTheme.headline5.copyWith(fontWeight: FontWeight.bold),
      subtitle2: theme.textTheme.bodyText1.copyWith(fontSize: 18.0, fontWeight: FontWeight.w300),
    );

    return MaterialApp(
      themeMode: ThemeMode.light,
      localizationsDelegates: [GlobalMaterialLocalizations.delegate],
      debugShowCheckedModeBanner: false,
      title: 'Caveo',
      theme: ThemeData(
          inputDecorationTheme:  InputDecorationTheme(
            errorStyle: TextStyles.errorStyle,
          ),
          primarySwatch: Colors.blue,
          primaryColor: const Color(0xff003897),
          colorScheme: theme.colorScheme.copyWith(
            secondary: const Color(0xff0090FF),
          ),
          focusColor: const Color(0xffe0005f),
          disabledColor: Colors.black54,
          fontFamily: 'Segoe',
          backgroundColor: Colors.white,
          errorColor: Colors.red,
          textTheme: textTheme,
          canvasColor:  const Color(0xfffafafa)),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.green,
        backgroundColor: const Color(0xff121212),
        bottomAppBarColor: Colors.grey.shade900,
        canvasColor: const Color(0xff121212),
        primaryColor: const Color(0xff003897),
        colorScheme: theme.colorScheme.copyWith(
          secondary: const Color(0xff0090FF),
          brightness: Brightness.dark,
        ),
      ),
      navigatorObservers: <NavigatorObserver>[observer],
      routes: {
        AppRoutes.home: (ctx) => MainView(),
        AppRoutes.splash: (ctx) =>  Splash(),
        AppRoutes.menu: (ctx) =>  ProfilePage(),

      },
      home: FutureBuilder<List<bool>>(
        future:  Future.wait([verifyLogin(context), showOnboarding(context)]),
        builder: (_, snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Text('Erro Future'),
            );
          }
          if (!snapshot.hasData) return Splash();

          List<bool> checks = snapshot.data;
          bool isLogged = checks.elementAt(0) ?? false;
          bool onboardShowed = checks.elementAt(1) ?? false;

          if (isLogged){
            return const MainView();
          }
          if (onboardShowed) return Login();

          return Onboarding();
        },
      ),
    );
  }

  Future<bool> verifyLogin(BuildContext context) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    return await authService.isAuthenticated();
  }

  Future<bool> showOnboarding(BuildContext context) async {
    final storage = Provider.of<StorageService>(context, listen: false);
    bool showed = await storage.getValue(key: 'onboard_showed');
    return showed;
  }
}
