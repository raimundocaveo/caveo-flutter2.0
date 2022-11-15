import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../models/graphic.dart';
import '../../../support/components/legend.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../components/billing_description_animated.dart';
import '../components/billing_pie_chart.dart';
import 'billing_chart_view_controller.dart';

abstract class BillingChartViewModeProtocol with ChangeNotifier {
  void refresh();
  bool isLoading();
  void showSheet();
  void chooseFilter(int index);
  String showDateRange();
  void updateLabelSectionChart(int index);

  bool get isVisible;
  String get getAmount;
  bool get hasNotAmount;
  String get currentDate;
  BillingChart get currentInfo;
  List<BillingChart> get dataBilling;
}

class BillingChartView extends StatelessWidget {
  final BillingChartProtocol viewModel;

  const BillingChartView({super.key, required this.viewModel});

  List<PieChartSectionData>? get _sectionsChart {
    if (viewModel.hasNotAmount) {
      return [
        PieChartSectionData(
          radius: 13,
          showTitle: false,
          color: ApplicationColors.lightGrey80,
        )
      ];
    }

    if (viewModel.dataBilling.isNotEmpty) {
      return viewModel.dataBilling.map((value) {
        return PieChartSectionData(
          radius: 13,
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

    return Expanded(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: AnimatedBuilder(
          animation: viewModel,
          builder: (_, __) {
            if (viewModel.isLoading()) return const LoadingPlaceholder();

            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(l10n.invoicingTitle, style: ApplicationTypography.label),
                      const SizedBox(width: 6),
                      Row(
                        children: [
                          InkWell(
                            onTap: viewModel.refresh,
                            child: const Icon(Icons.refresh, color: ApplicationColors.baseBlue01, size: 16),
                          ),
                          const SizedBox(width: 8),
                          InkWell(
                            child: Text(
                              viewModel.showDateRange(),
                              style: ApplicationTypography.segoeSemiBoldBlue(12),
                            ),
                            onTap: () => viewModel.showSheet(),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.calendar_month,
                            size: 16,
                            color: ApplicationColors.baseBlue01,
                          )
                        ],
                      )
                    ],
                  ),
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    BillingPieChart(
                      onTap: viewModel.updateLabelSectionChart,
                      sections: _sectionsChart,
                    ),
                    Column(
                      children: [
                        const Image(image: AssetImage(Constants.imCardPath)),
                        const SizedBox(height: 20),
                        BillingDescriptionAnimated(
                          amount: viewModel.getAmount,
                          isVisible: viewModel.isVisible,
                          status: viewModel.currentInfo.status,
                        ),
                      ],
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Legend(
                        label: l10n.billedLabel,
                        onTap: () => viewModel.updateLabelSectionChart(1),
                        color: ApplicationColors.green,
                      ),
                      Legend(
                        label: l10n.requestedLabel,
                        onTap: () => viewModel.updateLabelSectionChart(0),
                        color: ApplicationColors.yellow,
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Color _colorSection({BillingStatus? status, BillingStatus? currentStatus}) {
    var color = ApplicationColors.green;

    if (status != BillingStatus.billed) {
      color = ApplicationColors.yellow;
    }

    if (currentStatus != status) {
      color = color.withOpacity(0.5);
    }

    return color;
  }
}
