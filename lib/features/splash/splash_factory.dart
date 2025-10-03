import 'package:flutter/material.dart';

import '../../shared/services/v2/async_http_client.dart';
import '../../support/utils/session_manager.dart';
import '../geolocation/data/repository/geolocator_repository_impl.dart';
import '../terms/repositories/terms_repository_impl.dart';
import '../terms/services/terms_service_impl.dart';
import 'splash/splash_view_controller.dart';
import 'splash/splash_view_model.dart';

export 'splash/splash_view_controller.dart';

class SplashFactory {
  static const String route = '/splash';

  static StatefulWidget splash() {
    final sessionManager = SessionManager.instance;

    final httpClient = AsyncHttpClientPainelAdmin();

    final termsService = TermsServiceImpl(
      httpClient: httpClient,
    );

    final viewModel = SplashViewModel(
      sessionManager: sessionManager,
      termsRepository: TermsRepositoryImpl(
        getGeolocationRepository: GeolocatorRepositoryImpl(),
        termsService: termsService,
      ),
    );

    return SplashViewController(viewModel: viewModel);
  }
}
