import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../models/graphic.dart';
import '../../../support/components/legend.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/svg_viewer.dart';
import '../components/billing_pie_chart.dart';

abstract class BillingChartViewModeProtocol {
  bool get isVisible;
  String get getAmount;
  bool get hasNotAmount;
  String get currentDate;
  BillingChart get currentInfo;
  List<BillingChart> get dataBilling;

  void didTapDataPicker();
  void updateLabelSectionChart(int index);
}

class BillingChartView extends StatelessWidget {
  final BillingChartViewModeProtocol viewModel;
  final double width;

  const BillingChartView({super.key, required this.viewModel, required this.width});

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
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 24,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Legend(
                label: l10n.requestedLabel,
                onTap: () => viewModel.updateLabelSectionChart(0),
                color: ApplicationColors.yellow,
              ),
              const VerticalDivider(
                thickness: 2,
                color: ApplicationColors.lightGrey,
              ),
              Legend(
                label: l10n.billedLabel,
                onTap: () => viewModel.updateLabelSectionChart(1),
                color: ApplicationColors.green,
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Spacer(),
        Expanded(
          flex: 20,
          child: Stack(
            alignment: Alignment.center,
            children: [
              BillingPieChart(
                onTap: viewModel.updateLabelSectionChart,
                sections: _sectionsChart,
              ),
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
                    style: ApplicationTypography.poppinsSemiBold(22, ApplicationColors.blackColor),
                  ).placeholder(isLoading: viewModel.isVisible),
                  const SizedBox(height: 20),
                  InkWell(
                    onTap: viewModel.didTapDataPicker,
                    child: Container(
                      height: 30,
                      width: 96,
                      decoration: BoxDecoration(
                        color: ApplicationColors.grey.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(
                              FontAwesomeIcons.calendar,
                              color: ApplicationColors.lightGrey.withOpacity(0.7),
                              size: 16,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              l10n.homeViewPeriodChartLabel,
                              style: ApplicationTypography.poppinsMedium(10, ApplicationColors.lightGrey),
                            ),
                          ],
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
      color = color.withOpacity(0.8);
    }

    return color;
  }
}
