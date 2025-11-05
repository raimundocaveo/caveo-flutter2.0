import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../config/router/app_router.dart';
import '../features/auth/services/auth_storage.dart';
import '../features/terms/terms_viewmodel.dart';
import '../localization/localization.dart';
import '../support/styles/application_themes.dart';
import '../support/utils/localize.dart';

/// RouteObserver global para compatibilidade com código legado
final RouteObserver<ModalRoute<dynamic>> routeObserver =
    RouteObserver<ModalRoute<dynamic>>();

class CaveoApp extends StatefulWidget {
  const CaveoApp({super.key});

  @override
  State<CaveoApp> createState() => _CaveoAppState();
}

class _CaveoAppState extends State<CaveoApp> with WidgetsBindingObserver {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    
    // Inicializa o router com as dependências necessárias
    _router = AppRouter.createRouter(
      authStorage: context.read<AuthStorage>(),
      termsViewModel: context.read<TermsViewModel>(),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      theme: ApplicationThemes.theme,
      debugShowCheckedModeBanner: false,
      supportedLocales: Localization.supportedLocales,
      localizationsDelegates: Localization.localizationsDelegates,
      onGenerateTitle: (context) => Localize.instance.of(context).appTitle,
    );
  }
}
