import 'dart:io';

import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/gradient_background/header_backgroud.dart';
import '../../../../design-system/ui/rounded_footer/rounded_footer.dart';
import '../../../../design-system/ui/switch_activator/switch_activator.dart';
import '../viewmodel/permissions_viewmodel.dart';
import 'activity_permissions_tray_description.dart';
import 'location_permissions_tray_description.dart';
import 'permissions_description.dart';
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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    // When the app resumes (user comes back from settings), refresh permission status
    if (state == AppLifecycleState.resumed) {
      final viewModel = context.read<PermissionsViewModel>();
      viewModel.getLocationPermissionStatus();
      if (Platform.isIOS) {
        viewModel.getActivityPermissionStatus();
      }
    }
  }

  void _showTrayLocationModal() {
    showModalBottomSheet(
      context: context,
      builder: (context) => PermissionsTray(
        title: 'Como permitir a localização no seu dispositivo',
        description: const LocationPermissionsTrayDescription(),
        onButtonPressed: () {
          openAppSettings();
        },
      ),
    );
  }

  void _showTrayActivityModal() {
    showModalBottomSheet(
      context: context,
      builder: (context) => PermissionsTray(
        title: 'Como permitir o acompanhamento de atividade no seu dispositivo',
        description: const ActivityPermissionsTrayDescription(),
        onButtonPressed: () {
          openAppSettings();
        },
      ),
    );
  }

  void _handlePermissionsCompleted() {
    // Set the permissions as completed in the ViewModel
    final viewModel = context.read<PermissionsViewModel>();
    viewModel.setHasPermissionsToTrue();

    // Navigate to the intended screen or home
    if (widget.returnRoute != null) {
      Navigator.pushReplacementNamed(
        context,
        widget.returnRoute!,
        arguments: widget.returnArguments,
      );
    } else {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PermissionsViewModel>();

    return SafeArea(
      top: false,
      child: Scaffold(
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
                titleWidget: const PermissionTitle(),
                backgroundColor: Tokens.colors.darkBackground.s500,
                titleColor: Tokens.colors.neutralLight.s500,
                descriptionColor: Tokens.colors.neutralLight.s600,
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Tokens.spacing.s20,
                  vertical: Tokens.spacing.s32,
                ),
                child: Column(
                  children: [
                    Text(
                      'Ative as permissões abaixo para continuar usando o app Caveo.',
                      style: Tokens.typography.paragraph01Regular.copyWith(
                        color: Tokens.colors.neutralDark.s500,
                      ),
                    ),
                    SizedBox(height: Tokens.spacing.s16),
                    // switch activator triggers the modal when tapped and state becomes enabled
                    Container(
                      decoration: BoxDecoration(
                        color: Tokens.colors.lightBackground.s500,
                        borderRadius:
                            BorderRadius.circular(Tokens.borderRadius.r8),
                      ),
                      child: SwitchActivator(
                        title: 'Localização',
                        onTap:
                            _showTrayLocationModal, // Tapping anywhere shows the modal
                        value: viewModel
                            .locationPermissionDisabled, // Read-only from ViewModel
                        onChanged: (value) {
                          // Always show the modal regardless of the value
                          // Don't change any state here - let the ViewModel control it
                          _showTrayLocationModal();
                        },
                      ),
                    ),
                    SizedBox(height: Tokens.spacing.s12),
                    PermissionsDescription(
                      description:
                          'Geolocalização do seu aparelho para acompanharmos e fornecermos serviços especializados. ',
                      onLinkTap: _showTrayLocationModal,
                    ),
                    SizedBox(height: Tokens.spacing.s16),
                    if (Platform.isIOS) ...[
                      Container(
                        decoration: BoxDecoration(
                          color: Tokens.colors.lightBackground.s500,
                          borderRadius:
                              BorderRadius.circular(Tokens.borderRadius.r8),
                        ),
                        child: SwitchActivator(
                          title: 'Acompanhamento de atividade',
                          onTap: _showTrayActivityModal,
                          value: viewModel
                              .activityPermissionDisabled, // Read-only from ViewModel
                          onChanged: (value) {
                            // Always show the modal regardless of the value
                            _showTrayActivityModal();
                          },
                        ),
                      ),
                      SizedBox(height: Tokens.spacing.s12),
                      PermissionsDescription(
                        description:
                            'Acompanhamento de sua atividade no app para melhorarmos a experiência como um todo. ',
                        onLinkTap: _showTrayActivityModal,
                      ),
                    ],
                    // Add bottom padding to account for the RoundedFooter
                    SizedBox(height: Tokens.spacing.s80),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: RoundedFooter(
          onButtonPressed: () {
            final allPermissionsGranted = Platform.isIOS
                ? (viewModel.locationPermissionDisabled &&
                    viewModel.activityPermissionDisabled)
                : viewModel.locationPermissionDisabled;

            if (allPermissionsGranted) {
              _handlePermissionsCompleted();
            }
          },
          buttonText: 'Concluir',
          isButtonDisabled: Platform.isIOS
              ? (viewModel.locationPermissionDisabled &&
                  viewModel.activityPermissionDisabled)
              : viewModel.locationPermissionDisabled,
        ),
      ),
    );
  }
}
