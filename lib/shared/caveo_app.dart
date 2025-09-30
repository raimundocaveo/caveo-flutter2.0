import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../features/permissions/data/repository/get_activity_permission_repository_impl.dart';
import '../features/permissions/data/repository/get_activity_permission_status_repository_impl.dart';
import '../features/permissions/data/repository/get_location_permission_repository_impl.dart';
import '../features/permissions/data/repository/get_location_permission_status_repository_impl.dart';
import '../features/permissions/data/service/get_activity_permission_gateway_impl.dart';
import '../features/permissions/data/service/get_activity_permission_status_gateway_impl.dart';
import '../features/permissions/data/service/get_location_permission_gateway_impl.dart';
import '../features/permissions/data/service/get_location_permission_status_gateway_impl.dart';
import '../features/permissions/ui/viewmodel/permissions_viewmodel.dart';
import '../features/permissions/ui/widgets/permissions_screen.dart';
import '../features/splash/splash_factory.dart';
import '../features/terms/repositories/terms_repository_impl.dart';
import '../features/terms/services/terms_service_impl.dart';
import '../features/terms/terms_viewmodel.dart';
import '../support/styles/application_themes.dart';
import '../support/utils/localize.dart';
import '../support/utils/mobile_router.dart';
import '../support/utils/permissions_guarded_route_wrapper.dart';
import '../support/utils/permissions_router_observer.dart';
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
      home: PermissionsGuardedRouteWrapper(
        viewModel: PermissionsViewModel(
          locationRepository: GetLocationPermissionRepositoryImpl(
              gateway: GetLocationPermissionGatewayImpl()),
          locationsStatusRepository: GetLocationPermissionStatusRepositoryImpl(
              gateway: GetLocationPermissionStatusGatewayImpl()),
          activityStatusRepository: GetActivityPermissionStatusRepositoryImpl(
              gateway: GetActivityPermissionStatusGatewayImpl()),
          activityRepository: GetActivityPermissionRepositoryImpl(
              gateway: GetActivityPermissionGatewayImpl()),
        ),
        sessionManager: SessionManager.instance,
        child: TermsGuardedRouteWrapper(
          sessionManager: SessionManager.instance,
          termsRepository: TermsRepositoryImpl(
            termsService: TermsServiceImpl(
              httpClient: AsyncHttpClientPainelAdmin(),
            ),
          ),
          child: SplashFactory.splash(),
        ),
      ),
      navigatorKey: MobileRouter.navigatorKey,
      supportedLocales: Localization.supportedLocales,
      localizationsDelegates: Localization.localizationsDelegates,
      onGenerateTitle: (context) => Localize.instance.of(context).appTitle,
      navigatorObservers: [
        PermissionsRouterObserver(
          viewModel: PermissionsViewModel(
            locationRepository: GetLocationPermissionRepositoryImpl(
                gateway: GetLocationPermissionGatewayImpl()),
            locationsStatusRepository:
                GetLocationPermissionStatusRepositoryImpl(
                    gateway: GetLocationPermissionStatusGatewayImpl()),
            activityStatusRepository: GetActivityPermissionStatusRepositoryImpl(
                gateway: GetActivityPermissionStatusGatewayImpl()),
            activityRepository: GetActivityPermissionRepositoryImpl(
                gateway: GetActivityPermissionGatewayImpl()),
          ),
          sessionManager: SessionManager.instance,
        ),
        TermsRouteObserver(
          viewModel: TermsViewModel(
            termsRepository: TermsRepositoryImpl(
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
