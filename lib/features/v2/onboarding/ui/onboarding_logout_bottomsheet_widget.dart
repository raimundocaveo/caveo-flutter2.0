import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/mobile_router.dart';
import '../../../../support/utils/session_manager.dart';
import '../view_models/onboarding_viewmodel.dart';

class OnboardingLogoutBottomsheetWidget extends StatefulWidget {
  const OnboardingLogoutBottomsheetWidget({
    super.key,
  });

  @override
  State<OnboardingLogoutBottomsheetWidget> createState() =>
      _OnboardingLogoutBottomsheetWidgetState();
}

class _OnboardingLogoutBottomsheetWidgetState
    extends State<OnboardingLogoutBottomsheetWidget> {
  late OnboardingViewModel onboardingViewModel;

  final SessionManagerProtocol sessionManager = SessionManager.instance;

  @override
  void initState() {
    super.initState();
    onboardingViewModel = context.read<OnboardingViewModel>();
    onboardingViewModel.logoutCommand.addListener(_listenableLogout);
  }

  Future<void> _listenableLogout() async {
    if (onboardingViewModel.logoutCommand.value.isSuccess) {
      await MobileRouter.navigatorKey.currentState?.pushNamedAndRemoveUntil(
        '/login',
        (_) => false,
      );

      return;
    }

    if (onboardingViewModel.logoutCommand.value.isFailure) {
      if (!context.mounted) return;

      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao sair da conta',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: () async => await onboardingViewModel.logout(),
        height: 350,
      );
    }
  }

  @override
  void dispose() {
    onboardingViewModel.logoutCommand.removeListener(_listenableLogout);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    onboardingViewModel = context.watch<OnboardingViewModel>();
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.3,
      width: MediaQuery.of(context).size.width,
      child: Padding(
        padding: const EdgeInsets.only(top: 32, right: 16, left: 16),
        child: Column(
          children: [
            Flex(
              direction: Axis.vertical,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Tokens.colors.neutral.s100,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Icon(
                    Icons.person_outline,
                    color: Tokens.colors.neutral.s500,
                    size: 56,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  onboardingViewModel.user?.name ?? '-',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Tokens.colors.neutral.s900,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  onboardingViewModel.user?.email ?? '-',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Tokens.colors.neutral.s500,
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: ListenableBuilder(
                    listenable: onboardingViewModel.logoutCommand,
                    builder: (context, child) {
                      return ButtonWidget(
                        variant: ButtonVariant.secondary,
                        isLoading:
                            onboardingViewModel.logoutCommand.value.isRunning,
                        text: 'Sair da conta',
                        onPressed: () =>
                            onboardingViewModel.logoutCommand.execute(),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 14),
              ],
            )
          ],
        ),
      ),
    );
  }
}
