import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../support/utils/session_manager.dart';
import '../view_models/onboarding_viewmodel.dart';

class OnboardingLogoutBottomsheetWidget extends StatelessWidget {
  late OnboardingViewModel onboardingViewModel;

  OnboardingLogoutBottomsheetWidget({
    super.key,
  });

  final SessionManagerProtocol sessionManager = SessionManager.instance;

  @override
  Widget build(BuildContext context) {
    onboardingViewModel = context.watch<OnboardingViewModel>();
    return Theme(
      data: Theme.of(context).copyWith(
        bottomSheetTheme: const BottomSheetThemeData(
          backgroundColor: Colors.white,
        ),
      ),
      child: SizedBox(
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
                              onboardingViewModel.logoutCommand.isRunning,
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
      ),
    );
  }
}
