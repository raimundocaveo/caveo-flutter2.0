import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../features/splash/splash_factory.dart';
import '../support/styles/application_themes.dart';
import '../support/utils/localize.dart';
import '../support/utils/mobile_router.dart';

final RouteObserver<ModalRoute<dynamic>> routeObserver =
    RouteObserver<ModalRoute<dynamic>>();

class CaveoApp extends StatelessWidget {
  const CaveoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: MobileRouter.routes,
      theme: ApplicationThemes.theme,
      debugShowCheckedModeBanner: false,
      home: SplashFactory.splash(),
      navigatorKey: MobileRouter.navigatorKey,
      supportedLocales: Localization.supportedLocales,
      localizationsDelegates: Localization.localizationsDelegates,
      onGenerateTitle: (context) => Localize.instance.of(context).appTitle,
      navigatorObservers: [routeObserver],
    );
  }
}
