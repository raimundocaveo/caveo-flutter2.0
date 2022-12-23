// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../support/components/counterdown.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/placeholders/text_animation_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';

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

    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecorationApp.baseGradientBackground,
        ),
        title: Text(l10n.taxes),
      ),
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
                  Align(child: SvgPicture.asset(Constants.icLockerPath)),
                  const SizedBox(height: 40),
                  Text(
                    l10n.taxVerificationSmsMessage,
                    textAlign: TextAlign.center,
                    style: ApplicationTypography.poppinsSemiBold(
                      18,
                      ApplicationColors.darkGrey,
                    ),
                  ),
                  const SizedBox(height: 40),
                  TextField(
                    onChanged: viewModel.updateCode,
                    decoration: InputDecoration(
                      hintText: l10n.taxLetsbankCodeInputTitle,
                      errorText: viewModel.errorTextCode,
                      errorStyle: ApplicationTypography.poppinsRegular(
                        14,
                        ApplicationColors.lightRed,
                      ),
                    ),
                    style: ApplicationTypography.poppinsRegular(
                      18,
                      ApplicationColors.lightGrey02,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text.rich(
                    TextSpan(
                      children: [
                        WidgetSpan(
                          child: Text(
                            l10n.taxCodeExpirationMessage,
                            style: ApplicationTypography.poppinsRegular(
                              14,
                              ApplicationColors.baseBlue01,
                            ),
                          ),
                        ),
                        WidgetSpan(
                          child: Counterdown(onFinishedTimer: viewModel.finishedCounterdown),
                        ),
                        WidgetSpan(
                          child: Text(
                            l10n.minutesLabel,
                            style: ApplicationTypography.poppinsRegular(
                              14,
                              ApplicationColors.baseBlue01,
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
