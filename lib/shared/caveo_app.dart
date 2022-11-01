import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../support/styles/application_themes.dart';
import '../support/utils/localize.dart';
import '../support/utils/mobile_router.dart';

class CaveoApp extends StatelessWidget {
  const CaveoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.light,
      routes: MobileRouter.routes,
      theme: ApplicationThemes.theme,
      debugShowCheckedModeBanner: false,
      initialRoute: MobileRouter.initialRoute,
      navigatorKey: MobileRouter.navigatorKey,
      supportedLocales: Localization.supportedLocales,
      localizationsDelegates: Localization.localizationsDelegates,
      onGenerateTitle: (context) => Localize.instance.of(context).appTitle,
    );
  }
}
