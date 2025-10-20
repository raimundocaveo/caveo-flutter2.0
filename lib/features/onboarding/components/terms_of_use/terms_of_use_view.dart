import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../shared/components/rounded_button.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/localize.dart';
import '../../../../support/utils/svg_viewer.dart';
import 'terms_of_use_item/terms_of_use_item_view.dart';

abstract class TermsOfUseViewModelProtocol extends ChangeNotifier {
  String get title;
  bool get isLoading;
  bool get isDisabled;
  bool get checkboxValue;
  List<TermsOfUseItemViewModelProtocol> get termsItemViewModels;

  void didTapAcceptTermsOfUse(bool? value);
  void didTapPreviousFormStep();
  void didTapConditions();
  void didTapNextStep();
}

class TermsOfUseView extends StatelessWidget {
  final TermsOfUseViewModelProtocol viewModel;

  const TermsOfUseView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: AppColors.transparent,
        leading: GestureDetector(
          onTap: viewModel.didTapPreviousFormStep,
          child: Container(
            height: 52,
            width: 52,
            margin: const EdgeInsets.only(top: 8, left: 24),
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.whiteGrey,
            ),
            child: const SvgViewer(
              assetPath: Constants.icArrowBack,
              color: AppColors.darkGrey01,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              viewModel.title,
              textAlign: TextAlign.left,
              style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey),
            ),
            Container(
              margin: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.lightGrey.withAlpha(51)),
              ),
              child: Column(
                children: viewModel.termsItemViewModels
                    .map((viewModel) => TermsOfUseItemView(
                          viewModel: viewModel,
                        ))
                    .toList(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: GestureDetector(
                onTap: viewModel.didTapConditions,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      FontAwesomeIcons.circleQuestion,
                      color: AppColors.blueHight,
                      size: 16,
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Text(
                        l10n.termsOfUseSeeDetailsInputTitle,
                        style: AppFonts.golosTextBold(13, AppColors.blueHight),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ListenableBuilder(
              listenable: viewModel,
              builder: (context, __) {
                final textScale = MediaQuery.textScalerOf(context).scale(1.0);
                return Column(
                  children: [
                    CheckboxListTile(
                      value: viewModel.checkboxValue,
                      activeColor: AppColors.blueHight,
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      onChanged: viewModel.didTapAcceptTermsOfUse,
                      title: Text(
                        l10n.termsOfUseConditionLabel,
                        style: AppFonts.golosTextMedium(12, AppColors.darkGrey),
                      ),
                    ),
                    const SizedBox(height: 32),
                    RoundedButton(
                      loading: viewModel.isLoading,
                      disabled: viewModel.isDisabled,
                      onPressed: viewModel.didTapNextStep,
                      label: l10n.termsOfUseAgreeInputTitle,
                      height: textScale > 1 ? 20 * textScale : null,
                    ),
                    const SizedBox(height: 40),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
