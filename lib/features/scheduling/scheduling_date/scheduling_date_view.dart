import 'package:flutter/material.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../support/extensions/general_extensions.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/svg_viewer.dart';
import '../components/option_item.dart';

abstract class SchedulingDateViewModelProtocol extends ChangeNotifier {
  bool get isLoading;
  bool get isDisabled;

  String? get date;
  String? get period;

  void didTapPreviousFormStep();
  void didTapNextStep();
  void didTapDatePicker();
  void didTapPeriodPicker(String? value);
}

class SchedulingDateView extends StatelessWidget {
  final SchedulingDateViewModelProtocol viewModel;

  const SchedulingDateView({super.key, required this.viewModel});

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
        child: ListenableBuilder(
          listenable: viewModel,
          builder: (_, __) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Text(
                  'Selecione a data e período',
                  style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey),
                ),
                const SizedBox(height: 32),
                OptionItem(
                  label: 'Informe uma data',
                  resultLabel: viewModel.date,
                  onTap: viewModel.didTapDatePicker,
                ),
                const SizedBox(height: 24),
                OptionItem(
                  label: 'Informe um período',
                  resultLabel: viewModel.period,
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: viewModel.period,
                      icon: viewModel.period.isNull()
                          ? const Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 18,
                            )
                          : const Padding(
                              padding: EdgeInsets.only(left: 4),
                              child: Icon(
                                Icons.check_rounded,
                                color: AppColors.green,
                              ),
                            ),
                      onChanged: viewModel.didTapPeriodPicker,
                      items: <String>['Matutino', 'Vespertino'].map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            value,
                            style: AppFonts.golosTextMedium(
                              14,
                              AppColors.darkGrey,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: ListenableBuilder(
          listenable: viewModel,
          builder: (_, __) {
            return RoundedButton(
              loading: viewModel.isLoading,
              disabled: viewModel.isDisabled,
              onPressed: viewModel.didTapNextStep,
              label: 'Agendar',
              textStyle: AppFonts.golosTextSemiBold(18, AppColors.white),
            );
          },
        ),
      ),
    );
  }
}
