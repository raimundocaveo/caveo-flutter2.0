import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';
import 'package:provider/provider.dart';

import '../features/auth/services/auth_storage.dart';
import '../features/geolocation/data/services/geolocator_service_impl.dart';
import '../features/splash/ui/splash_screen.dart';
import '../features/terms/repositories/terms_repository_impl.dart';
import '../features/terms/services/terms_service_impl.dart';
import '../features/terms/terms_viewmodel.dart';
import '../shared/services/session_replay/session_replay.dart';
import '../support/styles/application_themes.dart';
import '../support/utils/app_router_observer.dart';
import '../support/utils/localize.dart';
import '../support/utils/mobile_router.dart';
import '../support/utils/terms_guarded_route_wrapper.dart';
import 'services/v2/async_http_client.dart';

final RouteObserver<ModalRoute<dynamic>> routeObserver =
    RouteObserver<ModalRoute<dynamic>>();

class CaveoApp extends StatefulWidget {
  const CaveoApp({super.key});

  @override
  State<CaveoApp> createState() => _CaveoAppState();
}

class _CaveoAppState extends State<CaveoApp> with WidgetsBindingObserver {
  AppRouteObserver? appRouteObserver;
  // Note: A key is required for SessionReplayCapture
  final captureKey = GlobalKey();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    appRouteObserver ??= AppRouteObserver(
      termsViewModel: context.read<TermsViewModel>(),
      authStorage: context.read<AuthStorage>(),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
    // Handle session replay lifecycle changes
    SessionReplayUtils.handleAppLifecycleChange(state);
  }

  @override
  Widget build(BuildContext context) {
    bool canShowTerms() {
      return true;
    }

    // Note: SessionReplayCapture is not available in datadog_flutter_plugin 2.6.0
    // This is a placeholder for when it becomes available
    return MaterialApp(
      routes: MobileRouter.routes,
      navigatorKey: MobileRouter.navigatorKey,
      theme: ApplicationThemes.theme,
      debugShowCheckedModeBanner: false,
      home: TermsGuardedRouteWrapper(
        authStorage: context.read<AuthStorage>(),
        termsRepository: TermsRepositoryImpl(
          getGeolocationRepository: GeolocatorServiceImpl(
            httpClient: AsyncHttpClientPainelAdmin(
                authStorage: context.read<AuthStorage>()),
          ),
          termsService: TermsServiceImpl(
            httpClient: AsyncHttpClientPainelAdmin(
                authStorage: context.read<AuthStorage>()),
          ),
        ),
        canShowTerms: canShowTerms,
        child: const SplashScreen(),
      ),
      supportedLocales: Localization.supportedLocales,
      localizationsDelegates: Localization.localizationsDelegates,
      onGenerateTitle: (context) => Localize.instance.of(context).appTitle,
      navigatorObservers: [
        if (appRouteObserver != null) appRouteObserver!,
        routeObserver,
      ],
    );
  }
}
