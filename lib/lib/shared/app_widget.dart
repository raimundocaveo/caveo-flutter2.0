import 'package:caveo/shared/screens/auth/login.dart';
import 'package:caveo/shared/screens/main_view.dart';
import 'package:caveo/shared/screens/onboarding.dart';
import 'package:caveo/shared/screens/splash.dart';
import 'package:caveo/shared/services/auth_service.dart';
import 'package:caveo/shared/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_analytics/observer.dart';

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
          primarySwatch: Colors.blue,
          primaryColor: Color(0xff003897),
          colorScheme: theme.colorScheme.copyWith(
            secondary: Color(0xff0090FF),
          ),
          // accentColor: Color(0xff0090FF),
          focusColor: Color(0xffe0005f),
          disabledColor: Colors.black54,
          backgroundColor: Colors.white,
          errorColor: Colors.red,
          textTheme: textTheme,
          canvasColor: Color(0xfffafafa)),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.green,
        backgroundColor: Color(0xff121212),
        bottomAppBarColor: Colors.grey.shade900,
        canvasColor: Color(0xff121212),
        primaryColor: Color(0xff003897),
        // accentColor: Color(0xff0090FF)
        colorScheme: theme.colorScheme.copyWith(
          secondary: Color(0xff0090FF),
          brightness: Brightness.dark,
        ),
      ),
      navigatorObservers: <NavigatorObserver>[observer],
      home: FutureBuilder<List<bool>>(
        future: Future.wait([
          verifyLogin(context),
          showOnboarding(context),
        ]),
        builder: (
          _,
          snapshot,
        ) {
          if (snapshot.hasError)
            return Center(
              child: Text("Error"),
            );
          if (!snapshot.hasData) return Splash();

          List<bool> checks = snapshot.data;
          bool isLogged = checks.elementAt(0) ?? false;
          bool onboardShowed = checks.elementAt(1) ?? false;

          print('isLogged=' + isLogged.toString());
          print('onboardShowed=' + onboardShowed.toString());

          if (isLogged) return MainView();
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
    bool showed = await storage.getValue(key: "onboard_showed");
    return showed;
  }
}
