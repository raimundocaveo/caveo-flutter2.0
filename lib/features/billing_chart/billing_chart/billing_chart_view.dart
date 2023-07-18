import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../models/graphic.dart';
import '../../../support/components/legend.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/svg_viewer.dart';
import '../components/billing_pie_chart.dart';

abstract class BillingChartViewModeProtocol {
  bool get isVisible;
  String get getAmount;
  bool get hasNotAmount;
  bool get isRequestedPosition;
  List<bool> get isSelectedCharts;
  String get currentDate;
  BillingChart get currentInfo;
  List<BillingChart> get dataBilling;

  void didTapDataPicker();
  void didTapSelectChart(int chartPosition);
}

class BillingChartView extends StatelessWidget {
  final BillingChartViewModeProtocol viewModel;

  const BillingChartView({super.key, required this.viewModel});

  List<PieChartSectionData>? get _sectionsChart {
    if (viewModel.hasNotAmount) {
      return [
        PieChartSectionData(
          radius: 10,
          showTitle: false,
          color: ApplicationColors.grey.withOpacity(0.10),
        )
      ];
    }

    if (viewModel.dataBilling.isNotEmpty) {
      return viewModel.dataBilling.map((value) {
        return PieChartSectionData(
          radius: 10,
          showTitle: false,
          value: value.amount,
          color: _colorSection(status: value.status, currentStatus: viewModel.currentInfo.status),
        );
      }).toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Column(
      children: [
        Container(
          width: 260,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.lightGrey03,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: ToggleButtons(
              fillColor: AppColors.transparent,
              borderColor: AppColors.transparent,
              splashColor: AppColors.transparent,
              selectedBorderColor: AppColors.transparent,
              isSelected: viewModel.isSelectedCharts,
              borderRadius: BorderRadius.circular(25),
              onPressed: viewModel.didTapSelectChart,
              children: [
                Legend(
                  label: l10n.requestedLabel,
                  color: AppColors.orange,
                  filledColor: viewModel.isRequestedPosition ? AppColors.white : AppColors.lightGrey03,
                ),
                Legend(
                  label: l10n.issuedInvoicesLabel,
                  color: AppColors.green,
                  filledColor: viewModel.isRequestedPosition ? AppColors.lightGrey03 : AppColors.white,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Spacer(),
        Expanded(
          flex: 28,
          child: Stack(
            alignment: Alignment.center,
            children: [
              BillingPieChart(sections: _sectionsChart),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SvgViewer(
                    height: 36,
                    assetPath: Constants.icStrokeDocumentPath,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    viewModel.getAmount,
                    style: AppFonts.golosTextSemiBold(22, AppColors.darkGrey),
                  ).placeholder(isLoading: viewModel.isVisible),
                  const SizedBox(height: 20),
                  InkWell(
                    onTap: viewModel.didTapDataPicker,
                    child: Container(
                      height: 30,
                      width: 80,
                      decoration: BoxDecoration(
                        color: ApplicationColors.grey.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: FittedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const SvgViewer(
                                assetPath: Constants.icCalendarPath,
                                height: 16,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                l10n.homeViewPeriodChartLabel,
                                overflow: TextOverflow.ellipsis,
                                style: AppFonts.golosTextRegular(10, AppColors.lightGrey),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
        const Spacer(),
      ],
    );
  }

  Color _colorSection({BillingStatus? status, BillingStatus? currentStatus}) {
    var color = ApplicationColors.green;

    if (status != BillingStatus.billed) {
      color = ApplicationColors.yellow;
    }

    if (currentStatus != status) {
      color = color.withOpacity(0.2);
    }

    return color;
  }
}
