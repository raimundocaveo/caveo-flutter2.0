import 'package:caveo/shared/screens/main_view.dart';
import 'package:caveo/shared/screens/onboarding.dart';
import 'package:caveo/shared/services/auth_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_analytics/observer.dart';

class CaveoApp extends StatelessWidget {
  static FirebaseAnalytics analytics = FirebaseAnalytics();
  static FirebaseAnalyticsObserver observer = FirebaseAnalyticsObserver(analytics: analytics);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Caveo',
      theme: ThemeData(
          primarySwatch: Colors.blue,
          primaryColor: Color(0xff003897),
          accentColor: Color(0xff0090FF),
          focusColor: Color(0xffe0005f),
          disabledColor: Colors.black54,
          backgroundColor: Colors.white,
          errorColor: Colors.red,
          canvasColor: Color(0xfffafafa)),
      darkTheme: ThemeData(
          brightness: Brightness.dark,
          primarySwatch: Colors.green,
          backgroundColor: Color(0xff121212),
          bottomAppBarColor: Colors.grey.shade900,
          canvasColor: Color(0xff121212),
          primaryColor: Color(0xff003897),
          accentColor: Color(0xff0090FF)),
      navigatorObservers: <NavigatorObserver>[observer],
      home: FutureBuilder<bool>(
        future: verifyLogin(context),
        builder: (
          _,
          snapshot,
        ) {
          if (snapshot.hasData && snapshot.data == true) {
            print("login successful");
            return MainView();
          } else {
            print("no tokens found");
            return Onboarding();
          }
        },
      ),
    );
  }

  Future<bool> verifyLogin(BuildContext context) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    Response response = await authService.verify();
    return response.statusCode == 200;
  }
}
