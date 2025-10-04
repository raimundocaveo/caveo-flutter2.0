import 'package:flutter/material.dart';

import '../../shared/services/v2/async_http_client.dart';
import '../../support/utils/session_manager.dart';
import '../geolocation/data/repository/geolocator_repository_impl.dart';
import '../permissions/data/repository/get_activity_permission_repository_impl.dart';
import '../permissions/data/repository/get_location_permission_repository_impl.dart';
import '../permissions/data/services/get_activity_permission_gateway_impl.dart';
import '../permissions/data/services/get_location_permission_gateway_impl.dart';
import '../permissions/ui/viewmodel/permissions_viewmodel.dart';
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

    final permissionsViewModel = PermissionsViewModel(
      locationRepository: GetLocationPermissionRepositoryImpl(
          gateway: GetLocationPermissionGatewayImpl()),
      activityRepository: GetActivityPermissionRepositoryImpl(
          gateway: GetActivityPermissionGatewayImpl()),
    );

    final viewModel = SplashViewModel(
      sessionManager: sessionManager,
      termsRepository: TermsRepositoryImpl(
        getGeolocationRepository: GeolocatorRepositoryImpl(),
        termsService: termsService,
      ),
      permissionsViewModel: permissionsViewModel,
    );

    return SplashViewController(viewModel: viewModel);
  }
}
