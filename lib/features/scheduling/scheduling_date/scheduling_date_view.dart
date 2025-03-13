import 'package:flutter/material.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../support/extensions/general_extensions.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/svg_viewer.dart';
import '../../onboarding/components/selectable_anwser.dart';
import '../components/option_item.dart';

abstract class SchedulingDateViewModelProtocol extends ChangeNotifier {
  bool get isLoading;
  bool get isDisabled;
  bool get firstStep;
  String get groupValue;

  List<String> get periodList;

  String? get date;
  String? get period;
  String get buttonLabel;

  void radioChange(String? value);
  bool selectBoolean(String radioValue);

  void didTapPreviousFormStep();
  void didTapNextStep();
  void didTapDatePicker();
  void didTapPeriodPicker(String? value);
}

class SchedulingDateView extends StatefulWidget {
  final SchedulingDateViewModelProtocol viewModel;

  const SchedulingDateView({super.key, required this.viewModel});

  @override
  State<SchedulingDateView> createState() => _SchedulingDateViewState();
}

class _SchedulingDateViewState extends State<SchedulingDateView> {
  FocusNode meuFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.of(context).textScaleFactor;

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: AppColors.transparent,
        leading: GestureDetector(
          onTap: widget.viewModel.didTapPreviousFormStep,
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
          listenable: widget.viewModel,
          builder: (_, __) {
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              child: widget.viewModel.firstStep
                  ? _verifyWidget
                  : _dateSelectionWidget,
            );
          },
        ),
      ),
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(24),
        child: ListenableBuilder(
          listenable: widget.viewModel,
          builder: (_, __) {
            return RoundedButton(
              label: widget.viewModel.buttonLabel,
              loading: widget.viewModel.isLoading,
              disabled: widget.viewModel.isDisabled,
              onPressed: widget.viewModel.didTapNextStep,
              textStyle: AppFonts.golosTextSemiBold(18, AppColors.white),
              height: textScale > 1 ? textScale * 15 : null,
            );
          },
        ),
      ),
    );
  }

  Widget get _verifyWidget {
    final l10n = Localize.instance.l10n;

    return Column(
      key: const Key('verification'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text(
          l10n.schedulingDateHasDigitalCertificateLabel,
          style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey),
        ),
        const SizedBox(height: 24),
        Text(
          l10n.schedulingDateBirdIdMessageLabel,
          style: AppFonts.golosTextSemiBold(14, AppColors.grey),
        ),
        const SizedBox(height: 24),
        SelectableAnwser(
          label: l10n.yesLabel,
          radioValue: l10n.yesLabel,
          onChange: widget.viewModel.radioChange,
          groupValue: widget.viewModel.groupValue,
          selectBoolean: widget.viewModel.selectBoolean(l10n.yesLabel),
        ),
        const SizedBox(height: 24),
        SelectableAnwser(
          label: l10n.noLabel,
          radioValue: l10n.noLabel,
          onChange: widget.viewModel.radioChange,
          groupValue: widget.viewModel.groupValue,
          selectBoolean: widget.viewModel.selectBoolean(l10n.noLabel),
        ),
      ],
    );
  }

  Widget get _dateSelectionWidget {
    final l10n = Localize.instance.l10n;
    final textScale = MediaQuery.of(context).textScaleFactor;

    return Padding(
        padding: EdgeInsets.only(bottom: textScale > 1 ? 230 : 0),
        child: Column(
          key: const Key('date'),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              l10n.schedulingDateSelectDateLabel,
              style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey),
            ),
            const SizedBox(height: 24),
            OptionItem(
              label: l10n.schedulingDateInformDateInputTitle,
              resultLabel: widget.viewModel.date,
              onTap: widget.viewModel.didTapDatePicker,
              height: textScale > 1 ? textScale * 65 : 50,
            ),
            const SizedBox(height: 24),
            InkWell(
              onTap: () {},
              child: Container(
                height: textScale > 1 ? textScale * 70 : 50,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: ApplicationColors.lightBlue,
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 20),
                    Expanded(
                        flex: 5,
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            isExpanded: true,
                            value: widget.viewModel.period,
                            hint: SizedBox(
                              width: double.infinity,
                              child: Text(
                                l10n.schedulingDateInformPeriodInputTitle,
                                style: AppFonts.golosTextMedium(
                                    14, AppColors.darkGrey),
                                softWrap: true,
                                overflow: TextOverflow.visible,
                              ),
                            ),
                            icon: widget.viewModel.period.isNull()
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
                            onChanged: widget.viewModel.didTapPeriodPicker,
                            focusNode: meuFocusNode,
                            items: widget.viewModel.periodList
                                .map<DropdownMenuItem<String>>((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  value,
                                  style: AppFonts.golosTextMedium(
                                      14, AppColors.darkGrey),
                                  softWrap: true,
                                ),
                              );
                            }).toList(),
                          ),
                        )),
                    const SizedBox(width: 16),
                  ],
                ),
              ),
            ),
          ],
        ));
  }
}
