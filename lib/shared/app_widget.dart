import 'package:caveo/shared/screens/main_view.dart';
import 'package:caveo/shared/screens/onboarding.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CaveoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Widget firstPage;
    firstPage = Onboarding();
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
      home: firstPage,
    );
  }
}
