import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';

abstract class ConnectionStateViewModelProtocol {
  void didTapTryAgain();
}

class ConnectionStateView extends StatelessWidget {
  final ConnectionStateViewModelProtocol viewModel;

  const ConnectionStateView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    final textScaler = MediaQuery.maybeTextScalerOf(context);
    final scaleFactor = textScaler?.scale(1.0) ?? 1.0;

    return Scaffold(
      body: DefaultScrollView(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomRight,
              colors: [AppColors.blue, AppColors.baseBlue03],
            ),
          ),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Spacer(),
                SvgPicture.asset(Constants.icCaveoPath),
                const Spacer(flex: 3),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.wifi_off,
                          size: 52, color: AppColors.green),
                      const SizedBox(height: 32),
                      Text(
                        l10n.connectionStateErrorConnectionLabel,
                        style: AppFonts.golosTextSemiBold(24, AppColors.white),
                      ),
                      const SizedBox(height: 26),
                      Text(
                        l10n.connectionStateVerifyConnectionLabel,
                        textAlign: TextAlign.left,
                        style: AppFonts.golosTextSemiBold(
                          16,
                          AppColors.blueCircleAvatar,
                        ),
                      ),
                      const SizedBox(height: 100),
                      RoundedButton(
                        label: l10n.connectionStateTryAgainInputTitle,
                        flatColor: AppColors.waterGrey,
                        onPressed: viewModel.didTapTryAgain,
                        flatTextColor: AppColors.baseBlue03,
                        height: scaleFactor > 1 ? 75 * scaleFactor : null,
                      ),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
