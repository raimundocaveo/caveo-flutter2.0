import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'shared/app_module.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp])
      .then((_) {
    runApp( AppModule());
  });
}
