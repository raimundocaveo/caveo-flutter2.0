// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../support/components/counterdown.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/placeholders/text_animation_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/svg_viewer.dart';

abstract class LetsbankVerificationViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  String? get errorTextCode;

  void didTapConfirm();
  void finishedCounterdown();
  void updateCode(String code);
}

class LetsbankVerificationView<ViewModel extends LetsbankVerificationViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const LetsbankVerificationView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.taxes,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) return const TextAnimationPlaceholder();

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: DefaultScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  const Center(
                    child: SvgViewer(assetPath: Constants.icMessagePath),
                  ),
                  const SizedBox(height: 40),
                  Text(
                    l10n.taxVerificationSmsMessage,
                    textAlign: TextAlign.left,
                    style: AppFonts.golosTextSemiBold(
                      16,
                      AppColors.darkGrey,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      l10n.taxLetsbankCodeInputTitle,
                      style: AppFonts.golosTextMedium(14, AppColors.darkGrey),
                    ),
                  ),
                  TextField(
                    onChanged: viewModel.updateCode,
                    decoration: InputDecoration(
                      errorText: viewModel.errorTextCode,
                      errorStyle: AppFonts.golosTextRegular(
                        14,
                        AppColors.lightRed,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(40),
                      ),
                    ),
                    style: AppFonts.golosTextRegular(
                      18,
                      AppColors.lightGrey02,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text.rich(
                    TextSpan(
                      children: [
                        WidgetSpan(
                          child: Text(
                            l10n.taxCodeExpirationMessage,
                            style: AppFonts.golosTextMedium(
                              14,
                              AppColors.baseBlue01,
                            ),
                          ),
                        ),
                        WidgetSpan(
                          child: Counterdown(onFinishedTimer: viewModel.finishedCounterdown),
                        ),
                        WidgetSpan(
                          child: Text(
                            l10n.minutesLabel,
                            style: AppFonts.golosTextMedium(
                              14,
                              AppColors.baseBlue01,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Spacer(),
                  SafeArea(
                    child: RoundedButton(
                      flat: true,
                      flatColor: AppColors.green,
                      label: l10n.taxConfirmPaymentLabel,
                      onPressed: viewModel.didTapConfirm,
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
