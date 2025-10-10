import 'dart:io';

import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/gradient_background/header_backgroud.dart';
import '../../../splash/splash_factory.dart';
import '../../domain/entity/permission_status_entity.dart';
import '../viewmodel/permissions_viewmodel.dart';
import 'activity_permissions_tray_description.dart';
import 'location_permissions_tray_description.dart';
import 'permissions_list.dart';
import 'permissions_rouded_footer.dart';
import 'permissions_title.dart';
import 'permissions_tray.dart';

class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({
    super.key,
    this.actions,
    this.returnRoute,
    this.returnArguments,
  });

  final Widget? actions;
  final String? returnRoute;
  final Object? returnArguments;

  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen>
    with WidgetsBindingObserver {
  late final PermissionsViewModel viewModel;
  bool _isModalShowing = false;
  bool _previousLocationStatus = false;
  bool _previousActivityStatus = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    viewModel = context.read<PermissionsViewModel>();
    viewModel.isPermissionsScreenActive = true;

    viewModel.addListener(_onPermissionStatusChanged);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel.checkExistingPermissions();
      _previousLocationStatus =
          viewModel.locationPermissionStatus.statusGranted;
      _previousActivityStatus =
          viewModel.activityPermissionStatus.statusGranted;
    });
  }

  @override
  void dispose() {
    viewModel.isPermissionsScreenActive = false;
    viewModel.removeListener(_onPermissionStatusChanged);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      viewModel.checkLocationPermissionStatus();
      if (Platform.isIOS) {
        viewModel.checkActivityPermissionStatus();
      }
    }
  }

  void _onPermissionStatusChanged() {
    final currentLocationStatus =
        viewModel.locationPermissionStatus.statusGranted;
    final currentActivityStatus =
        viewModel.activityPermissionStatus.statusGranted;

    // Check if location permission changed from false to true
    if (!_previousLocationStatus && currentLocationStatus && _isModalShowing) {
      Navigator.of(context).pop();
      _isModalShowing = false;
    }

    // Check if activity permission changed from false to true (iOS only)
    if (Platform.isIOS &&
        !_previousActivityStatus &&
        currentActivityStatus &&
        _isModalShowing) {
      Navigator.of(context).pop();
      _isModalShowing = false;
    }

    // Update previous states
    _previousLocationStatus = currentLocationStatus;
    _previousActivityStatus = currentActivityStatus;
  }

  void _showTrayLocationModal() {
    _isModalShowing = true;
    showModalBottomSheet(
      context: context,
      builder: (context) => PermissionsTray(
        title: 'Como permitir a localização no seu dispositivo',
        description: const LocationPermissionsTrayDescription(),
        onButtonPressed: () {
          _handlePermissionsRequest(viewModel.locationPermissionStatus);
        },
      ),
    ).then((_) {
      _isModalShowing = true;
    });
  }

  void _showTrayActivityModal() {
    _isModalShowing = true;
    showModalBottomSheet(
      context: context,
      builder: (context) => PermissionsTray(
        title: 'Como permitir o acompanhamento de atividade no seu dispositivo',
        description: const ActivityPermissionsTrayDescription(),
        onButtonPressed: () {
          _handlePermissionsRequest(viewModel.activityPermissionStatus);
        },
      ),
    ).then((_) {
      _isModalShowing = true;
    });
  }

  void _handlePermissionsRequest(PermissionEntity permission) {
    if (permission.statusPermanentlyDenied || permission.statusGranted) {
      openAppSettings();
    }
    viewModel.requestPermission(permission.type);
  }

  void _handlePermissionsCompleted() {
    viewModel.setHasPermissionsToTrue();
    Navigator.pushReplacementNamed(context, SplashFactory.route);
  }

  Future<void> _requestPermissions() async {
    await viewModel.checkLocationPermissionStatus();

    if (Platform.isIOS) {
      await viewModel.checkActivityPermissionStatus();
    }

    final allGranted = Platform.isIOS
        ? (viewModel.locationPermissionStatus.statusGranted &&
            viewModel.activityPermissionStatus.statusGranted)
        : viewModel.locationPermissionStatus.statusGranted;

    if (allGranted) {
      _handlePermissionsCompleted();
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PermissionsViewModel>();
    return Scaffold(
      backgroundColor: Tokens.colors.lightBackground.s50,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Tokens.colors.darkBackground.s500,
        surfaceTintColor: Tokens.colors.darkBackground.s500,
        automaticallyImplyLeading: false,
        elevation: 0,
        toolbarHeight: 0,
      ),
      body: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Column(
          children: [
            HeaderBackground(
              title: const PermissionTitle(),
              backgroundColor: Tokens.colors.darkBackground.s500,
              descriptionColor: Tokens.colors.neutralLight.s600,
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: Tokens.spacing.s20,
                vertical: Tokens.spacing.s32,
              ),
              child: PermissionsList(
                onLocationTap: _showTrayLocationModal,
                onActivityTap: _showTrayActivityModal,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: PermissionsRoundedFooter(
        locationPermissionDisabled:
            viewModel.locationPermissionStatus.statusGranted,
        activityPermissionDisabled:
            viewModel.activityPermissionStatus.statusGranted,
        handlePermissionsCompleted: _requestPermissions,
      ),
    );
  }
}
