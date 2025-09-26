import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../view_models/onboarding_viewmodel.dart';

class OnboardingLogoutBottomsheetWidget extends StatelessWidget {
  const OnboardingLogoutBottomsheetWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final onboardingViewModel = context.watch<OnboardingViewModel>();
    
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.3,
      width: MediaQuery.sizeOf(context).width,
      child: Padding(
        padding: const EdgeInsets.only(top: 32, right: 16, left: 16),
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildUserAvatar(),
                  const SizedBox(height: 16),
                  _buildUserName(onboardingViewModel),
                  const SizedBox(height: 8),
                  _buildUserEmail(onboardingViewModel),
                  const SizedBox(height: 24),
                  _buildLogoutButton(context, onboardingViewModel),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserAvatar() {
    return Container(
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
    );
  }

  Widget _buildUserName(OnboardingViewModel viewModel) {
    return Text(
      viewModel.user?.name ?? '-',
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: Tokens.colors.neutral.s900,
      ),
    );
  }

  Widget _buildUserEmail(OnboardingViewModel viewModel) {
    return Text(
      viewModel.user?.email ?? '-',
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Tokens.colors.neutral.s500,
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context, OnboardingViewModel viewModel) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width,
      child: ListenableBuilder(
        listenable: viewModel.logoutCommand,
        builder: (context, child) {
          return ButtonWidget(
            variant: ButtonVariant.secondary,
            isLoading: viewModel.logoutCommand.isRunning,
            text: 'Sair da conta',
            onPressed: () => viewModel.logoutCommand.execute(),
          );
        },
      ),
    );
  }
}
