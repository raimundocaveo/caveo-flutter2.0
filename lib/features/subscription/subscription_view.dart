import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../shared/components/rounded_button.dart';
import '../../shared/utils/gradients.dart';
import '../../support/components/default_scroll_view.dart';
import '../../support/placeholders/empty_placeholder.dart';
import '../../support/placeholders/loading_placeholder.dart';
import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/styles/application_colors.dart';
import '../../support/utils/localize.dart';

abstract class SubscriptionViewModelProtocol extends ChangeNotifier {
  String? get message;
  bool get isLoading;
  void didTapPage();
  void didTapWhatsApp();
  bool get hasWhatsAppNumber;
}

class SubscriptionView extends StatelessWidget {
  final SubscriptionViewModelProtocol viewModel;

  const SubscriptionView({super.key, required this.viewModel});

  Widget _selectPreviousButton(String label) {
    final message = viewModel.message ?? '';
    if (viewModel.hasWhatsAppNumber && message.isNotEmpty) return Container();

    return RoundedButton(label: label, onPressed: viewModel.didTapPage);
  }

  Widget _selectWhatsAppButton(String label) {
    if (!viewModel.hasWhatsAppNumber) return Container();

    return RoundedButton(
      label: label,
      onPressed: viewModel.didTapWhatsApp,
      flatTextColor: ApplicationColors.white,
      leftIcon: const Icon(FontAwesomeIcons.whatsapp),
      flatColor: ApplicationColors.greenMainButton01,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          l10n.signatureTitle,
          style: AppFonts.golosTextMedium(18, AppColors.white),
        ),
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
      ),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, _) {
          if (viewModel.isLoading) {
            return const LoadingPlaceholder();
          }

          return DefaultScrollView(
            child: Column(
              children: [
                const SizedBox(height: 16),
                const Spacer(),
                EmptyPlaceholder(
                  isSubscription: true,
                  message:
                      viewModel.message ?? l10n.canceledSubscriptionMessage,
                ),
                const Spacer(),
                const SizedBox(height: 16),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        _selectWhatsAppButton(l10n.whatsAppLabel),
                        const SizedBox(height: 16),
                        _selectPreviousButton(l10n.comeBackLabel),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }
}
