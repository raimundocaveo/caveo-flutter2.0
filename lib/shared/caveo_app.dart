import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../features/geolocation/data/repository/geolocator_repository_impl.dart';
import '../features/splash/splash_factory.dart';
import '../features/terms/repositories/terms_repository_impl.dart';
import '../features/terms/services/terms_service_impl.dart';
import '../features/terms/terms_viewmodel.dart';
import '../support/styles/application_themes.dart';
import '../support/utils/localize.dart';
import '../support/utils/mobile_router.dart';
import '../support/utils/session_manager.dart';
import '../support/utils/terms_guarded_route_wrapper.dart';
import '../support/utils/terms_router_observer.dart';
import 'services/v2/async_http_client.dart';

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
      home: TermsGuardedRouteWrapper(
        sessionManager: SessionManager.instance,
        termsRepository: TermsRepositoryImpl(
          getGeolocationRepository: GeolocatorRepositoryImpl(),
          termsService: TermsServiceImpl(
            httpClient: AsyncHttpClientPainelAdmin(),
          ),
        ),
        child: SplashFactory.splash(),
      ),
      navigatorKey: MobileRouter.navigatorKey,
      supportedLocales: Localization.supportedLocales,
      localizationsDelegates: Localization.localizationsDelegates,
      onGenerateTitle: (context) => Localize.instance.of(context).appTitle,
      navigatorObservers: [
        TermsRouteObserver(
          viewModel: TermsViewModel(
            termsRepository: TermsRepositoryImpl(
              getGeolocationRepository: GeolocatorRepositoryImpl(),
              termsService: TermsServiceImpl(
                httpClient: AsyncHttpClientPainelAdmin(),
              ),
            ),
          ),
          sessionManager: SessionManager.instance,
        ),
        routeObserver,
      ],
    );
  }
}
