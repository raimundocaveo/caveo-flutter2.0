import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../features/geolocation/data/services/geolocator_service_impl.dart';
import '../features/permissions/data/services/get_activity_permission_service_impl.dart';
import '../features/permissions/data/services/get_location_permission_service_impl.dart';
import '../features/permissions/domain/use_cases/get_activity_permission_use_case_impl.dart';
import '../features/permissions/domain/use_cases/get_location_permission_use_case_impl.dart';
import '../features/permissions/ui/viewmodel/permissions_viewmodel.dart';
import '../features/splash/splash_factory.dart';
import '../features/terms/repositories/terms_repository_impl.dart';
import '../features/terms/services/terms_service_impl.dart';
import '../features/terms/terms_viewmodel.dart';
import '../support/styles/application_themes.dart';
import '../support/utils/app_routes.dart';
import '../support/utils/localize.dart';
import '../support/utils/mobile_router.dart';
import '../support/utils/permissions_lifecycle_observer.dart';
import '../support/utils/session_manager.dart';
import '../support/utils/terms_guarded_route_wrapper.dart';
import '../support/utils/app_router_observer.dart';
import 'services/v2/async_http_client.dart';

final RouteObserver<ModalRoute<dynamic>> routeObserver =
    RouteObserver<ModalRoute<dynamic>>();

class CaveoApp extends StatefulWidget {
  const CaveoApp({super.key});

  @override
  State<CaveoApp> createState() => _CaveoAppState();
}

class _CaveoAppState extends State<CaveoApp> with WidgetsBindingObserver {
  late final PermissionsViewModel permissionsViewModel;

  @override
  void initState() {
    super.initState();

    permissionsViewModel = PermissionsViewModel(
      locationUseCase: GetLocationPermissionUseCaseImpl(
        service: GetLocationPermissionServiceImpl(),
      ),
      activityUseCase: GetActivityPermissionUseCaseImpl(
        service: GetActivityPermissionServiceImpl(),
      ),
    );

    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkPermissions();
    }
  }

  Future<void> _checkPermissions() async {
    final locationResult = await permissionsViewModel.getLocationPermission();
    final activityResult = await permissionsViewModel.getActivityPermission();

    if (!mounted) return;

    final hasLocationPermission =
        locationResult.fold((success) => success, (failure) => false);
    final hasActivityPermission =
        activityResult.fold((success) => success, (failure) => false);

    final allRequiredPermissionsGranted = Platform.isIOS
        ? (hasLocationPermission && hasActivityPermission)
        : hasLocationPermission;

    if (!allRequiredPermissionsGranted &&
        SessionManager.instance.hasSession &&
        mounted) {
      final navigator = MobileRouter.navigatorKey.currentState;
      if (navigator != null) {
        await navigator.pushNamedAndRemoveUntil(
            AppRoutes.permissions, (_) => false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final permissionsViewModel = PermissionsViewModel(
      locationUseCase: GetLocationPermissionUseCaseImpl(
        service: GetLocationPermissionServiceImpl(),
      ),
      activityUseCase: GetActivityPermissionUseCaseImpl(
        service: GetActivityPermissionServiceImpl(),
      ),
    );

    bool canShowTerms() {
      final locationDisabled = !permissionsViewModel.locationPermissionDisabled;
      final activityDisabled = Platform.isIOS
          ? !permissionsViewModel.activityPermissionDisabled
          : false;
      return !(locationDisabled || activityDisabled);
    }

    return MaterialApp(
      routes: MobileRouter.routes,
      navigatorKey: MobileRouter.navigatorKey,
      theme: ApplicationThemes.theme,
      debugShowCheckedModeBanner: false,
      home: PermissionsLifecycleObserver(
          viewModel: permissionsViewModel,
          sessionManager: SessionManager.instance,
          child: TermsGuardedRouteWrapper(
            sessionManager: SessionManager.instance,
            termsRepository: TermsRepositoryImpl(
              getGeolocationRepository: GeolocatorServiceImpl(),
              termsService: TermsServiceImpl(
                httpClient: AsyncHttpClientPainelAdmin(),
              ),
            ),
            canShowTerms: canShowTerms,
            child: SplashFactory.splash(),
          )),
      supportedLocales: Localization.supportedLocales,
      localizationsDelegates: Localization.localizationsDelegates,
      onGenerateTitle: (context) => Localize.instance.of(context).appTitle,
      navigatorObservers: [
        AppRouteObserver(
          viewModel: TermsViewModel(
            termsRepository: TermsRepositoryImpl(
              getGeolocationRepository: GeolocatorServiceImpl(),
              termsService: TermsServiceImpl(
                httpClient: AsyncHttpClientPainelAdmin(),
              ),
            ),
          ),
          sessionManager: SessionManager.instance,
          permissionsViewModel: permissionsViewModel,
        ),
        routeObserver,
      ],
    );
  }
}
