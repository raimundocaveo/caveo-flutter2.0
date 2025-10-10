import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';
import 'package:provider/provider.dart';

import '../features/auth/services/auth_storage.dart';
import '../features/geolocation/data/services/geolocator_service_impl.dart';
import '../features/permissions/data/services/get_activity_permission_service_impl.dart';
import '../features/permissions/data/services/get_activity_permission_status_service_impl.dart';
import '../features/permissions/data/services/get_location_permission_service_impl.dart';
import '../features/permissions/data/services/get_location_permission_status_service_impl.dart';
import '../features/permissions/domain/use_cases/get_activity_permission_status_use_case_impl.dart';
import '../features/permissions/domain/use_cases/get_activity_permission_use_case_impl.dart';
import '../features/permissions/domain/use_cases/get_location_permission_status_use_case_impl.dart';
import '../features/permissions/domain/use_cases/get_location_permission_use_case_impl.dart';
import '../features/permissions/ui/viewmodel/permissions_viewmodel.dart';
import '../features/splash/ui/splash_screen.dart';
import '../features/terms/repositories/terms_repository_impl.dart';
import '../features/terms/services/terms_service_impl.dart';
import '../features/terms/terms_viewmodel.dart';
import '../support/styles/application_themes.dart';
import '../support/utils/app_router_observer.dart';
import '../support/utils/app_routes.dart';
import '../support/utils/localize.dart';
import '../support/utils/mobile_router.dart';
import '../support/utils/session_manager.dart';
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
  late final PermissionsViewModel permissionsViewModel;
  late final AppRouteObserver appRouteObserver;
  final bool _isNavigatingToPermissions = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    permissionsViewModel = PermissionsViewModel(
      locationUseCase: GetLocationPermissionUseCaseImpl(
        service: GetLocationPermissionServiceImpl(),
      ),
      activityUseCase: GetActivityPermissionUseCaseImpl(
        service: GetActivityPermissionServiceImpl(),
      ),
      locationStatusUseCase: GetLocationPermissionStatusUseCaseImpl(
        service: GetLocationPermissionStatusServiceImpl(),
      ),
      activityStatusUseCase: GetActivityPermissionStatusUseCaseImpl(
        service: GetActivityPermissionStatusServiceImpl(),
      ),
    );
    appRouteObserver = AppRouteObserver(
      viewModel: TermsViewModel(
        termsRepository: TermsRepositoryImpl(
          getGeolocationRepository: GeolocatorServiceImpl(),
          termsService:
              TermsServiceImpl(httpClient: AsyncHttpClientPainelAdmin(authStorage: context.read<AuthStorage>())),
        ),
      ),
      sessionManager: SessionManager.instance,
      permissionsViewModel: permissionsViewModel,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.resumed) {
      if (_isNavigatingToPermissions) {
        return;
      }

      await permissionsViewModel.checkExistingPermissions();

      if (!mounted) {
        return;
      }

      if (!SessionManager.instance.hasSession) {
        return;
      }

      final locationGranted =
          permissionsViewModel.locationPermissionStatus.statusGranted;
      final activityGranted =
          permissionsViewModel.activityPermissionStatus.statusGranted;

      final allGranted = Platform.isIOS
          ? (locationGranted && activityGranted)
          : locationGranted;

      final navigator = MobileRouter.navigatorKey.currentState;
      if (navigator != null) {
        final lastRouteName = appRouteObserver.currentRouteName;

        if (permissionsViewModel.isPermissionsScreenActive) {
          appRouteObserver.currentRouteName = AppRoutes.permissions;
        }

        if (!allGranted) {
          if (lastRouteName == AppRoutes.permissions ||
              permissionsViewModel.isPermissionsScreenActive) {
            return;
          }

          await navigator.pushNamedAndRemoveUntil(
            AppRoutes.permissions,
            (_) => false,
          );

          appRouteObserver.currentRouteName = AppRoutes.permissions;
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    bool canShowTerms() {
      final locationDisabled =
          !permissionsViewModel.locationPermissionStatus.statusGranted;
      final activityDisabled = Platform.isIOS
          ? !permissionsViewModel.activityPermissionStatus.statusGranted
          : false;
      return !(locationDisabled || activityDisabled);
    }

    return ChangeNotifierProvider<PermissionsViewModel>.value(
      value: permissionsViewModel,
      child: MaterialApp(
        routes: MobileRouter.routes,
        navigatorKey: MobileRouter.navigatorKey,
        theme: ApplicationThemes.theme,
        debugShowCheckedModeBanner: false,
        home: TermsGuardedRouteWrapper(
          sessionManager: SessionManager.instance,
          termsRepository: TermsRepositoryImpl(
            getGeolocationRepository: GeolocatorServiceImpl(),
            termsService: TermsServiceImpl(
              httpClient: AsyncHttpClientPainelAdmin(authStorage: context.read<AuthStorage>()),
            ),
          ),
          canShowTerms: canShowTerms,
          child: const SplashScreen(),
        ),
        supportedLocales: Localization.supportedLocales,
        localizationsDelegates: Localization.localizationsDelegates,
        onGenerateTitle: (context) => Localize.instance.of(context).appTitle,
        navigatorObservers: [
          appRouteObserver,
          routeObserver,
        ],
      ),
    );
  }
}
