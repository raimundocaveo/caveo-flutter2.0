import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../support/styles/application_typography.dart';
import '../support/utils/localize.dart';
import '../support/utils/mobile_router.dart';

class CaveoApp extends StatelessWidget {
  const CaveoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme.copyWith(
      headline5: theme.textTheme.headline5?.copyWith(fontWeight: FontWeight.bold),
      subtitle2: theme.textTheme.bodyText1?.copyWith(fontSize: 18.0, fontWeight: FontWeight.w300),
    );

    return MaterialApp(
      themeMode: ThemeMode.light,
      routes: MobileRouter.routes,
      debugShowCheckedModeBanner: false,
      initialRoute: MobileRouter.initialRoute,
      navigatorKey: MobileRouter.navigatorKey,
      supportedLocales: Localization.supportedLocales,
      localizationsDelegates: Localization.localizationsDelegates,
      onGenerateTitle: (context) => Localize.instance.of(context).appTitle,
      theme: ThemeData(
        inputDecorationTheme: const InputDecorationTheme(
          errorStyle: ApplicationTypography.errorStyle,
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
        canvasColor: const Color(0xfffafafa),
      ),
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
    );
  }
}
