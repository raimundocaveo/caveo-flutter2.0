import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../../support/placeholders/loading_placeholder.dart';
import '../../../../../support/styles/app_fonts.dart';
import '../../../../../support/utils/constants.dart';
import '../../../../../support/utils/svg_viewer.dart';
import '../../ui/onboarding_button_widget.dart';
import '../../ui/onboarding_header_widget.dart';
import '../../ui/onboarding_help_button.dart';
import '../../ui/onboarding_profile_button.dart';
import '../view_models/user_viewmodel.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  late UserViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = Provider.of<UserViewModel>(context, listen: false);
    viewModel.loadCommand.addListener(_listenable);
    viewModel.loadCommand.execute();
  }

  @override
  void dispose() {
    super.dispose();
    viewModel.loadCommand.removeListener(_listenable);
  }

  void _listenable() {
    final viewModel = context.read<UserViewModel>();

    if (viewModel.loadCommand.isFailure) {
      showDefaultBottomSheet(
        title: 'Erro ao carregar as informações',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
        height: 350,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<UserViewModel>();

    return Scaffold(
      appBar: const OnboardingHeaderWidget(
        leading: Padding(
          padding: EdgeInsets.only(left: 16, top: 8, bottom: 8),
          child: OnboardingProfileButton(),
        ),
        title: SvgViewer(
          assetPath: Constants.icCaveoLogoPath,
          color: Color(0xFF65E07C),
          height: 35,
          width: 35,
        ),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: OnboardingHelpButton(),
          )
        ],
      ),
      body: RefreshIndicator(
        onRefresh: viewModel.loadCommand.execute,
        child: AnimatedBuilder(
          animation: viewModel.loadCommand,
          builder: (_, __) {
            if (viewModel.loadCommand.isRunning) {
              return const LoadingPlaceholder();
            }

            return ListView(
              padding: EdgeInsets.symmetric(vertical: Tokens.spacing.s16),
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Olá, Mariana!',
                        style: AppFonts.golosTextRegular(
                          18,
                          Tokens.colors.neutral.s500,
                        ),
                      ),
                      Text(
                        'Vamos começar a abrir a sua empresa? Tudo acontece por aqui! É só seguir os passos abaixo.',
                        style: AppFonts.golosTextBold(
                          18,
                          Tokens.colors.neutral.s900,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s16),
          child: ListenableBuilder(
            listenable: viewModel.loadCommand,
            builder: (_, __) {
              return OnboardingButtonWidget(
                text: 'Enviar Documentação',
                onPressed: () {},
                isDisabled: viewModel.loadCommand.isRunning,
              );
            },
          ),
        ),
      ),
    );
  }
}
