import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/gradient_background/header_backgroud.dart';
import '../../../../design-system/ui/rounded_footer/rounded_footer.dart';
import '../../../../design-system/ui/switch_activator/switch_activator.dart';
import '../viewmodel/permissions_viewmodel.dart';
import 'permissions_description.dart';
import 'permissions_title.dart';
import 'permissions_tray.dart';

class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({super.key, this.actions});

  final Widget? actions;

  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen> {
  // Remove late final and initialize in build method properly
  PermissionsViewModel? _viewModel;

  @override
  void initState() {
    super.initState();
  }

  void _showTrayLocationModal() {
    showModalBottomSheet(
      context: context,
      builder: (context) => PermissionsTray(
        title: 'Como permitir a localização no seu dispositivo',
        description:
            'No seu celular, abra as Configurações e procure pelo app Caveo. Toque nele e ative a opção Localização. Assim, o app consegue usar sua posição para funcionar do jeito certo.',
        onButtonPressed: () {},
      ),
    );
  }

  void _showTrayActivityModal() {
    showModalBottomSheet(
      context: context,
      builder: (context) => PermissionsTray(
        title: 'Como permitir o acompanhamento de atividade no seu dispositivo',
        description:
            'Abra as confirgurações, procure o app Caveo e ative a opção Acompanhamento de Atividade. Dessa forma, o aplicativo pode acompanhar suas atividades e entregar a experiência completa.',
        onButtonPressed: () {},
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PermissionsViewModel>();
    var locationPermissionEnabled = viewModel.locationPermissionEnabled;
    var activityPermissionEnabled = viewModel.activityPermissionEnabled;

    return Scaffold(
      backgroundColor: Tokens.colors.lightBackground.s500,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Tokens.colors.darkBackground.s500,
        surfaceTintColor: Tokens.colors.darkBackground.s500,
        automaticallyImplyLeading: false,
        elevation: 0,
        toolbarHeight: 0,
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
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
                decoration: BoxDecoration(
                  color: Tokens.colors.neutralLight.s500,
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
                    SwitchActivator(
                      title: 'Localização',
                      onTap: _showTrayLocationModal,
                      value: locationPermissionEnabled,
                      onChanged: (value) {
                        setState(() {
                          locationPermissionEnabled = value;
                        });
                      },
                    ),
                    SizedBox(height: Tokens.spacing.s12),
                    PermissionsDescription(
                      description:
                          'Geolocalização do seu aparelho para acompanharmos e fornecermos serviços especializados. ',
                      onLinkTap: _showTrayLocationModal,
                    ),
                    SizedBox(height: Tokens.spacing.s16),
                    SwitchActivator(
                      title: 'Acompanhamento de atividade',
                      onTap: _showTrayActivityModal,
                      value: activityPermissionEnabled,
                      onChanged: (value) {
                        setState(() {
                          activityPermissionEnabled = value;
                        });
                      },
                    ),
                    SizedBox(height: Tokens.spacing.s12),
                    PermissionsDescription(
                      description:
                          'Monitoramento de atividades do aplicativo para melhorar sua experiência e fornecer insights personalizados. ',
                      onLinkTap: _showTrayActivityModal,
                    ),
                    // Add bottom padding to account for the RoundedFooter
                    SizedBox(height: Tokens.spacing.s80),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: RoundedFooter(
        onButtonPressed: () {},
        buttonText: 'Concluir',
        isButtonDisabled:
            (locationPermissionEnabled && activityPermissionEnabled),
      ),
    );
  }
}
