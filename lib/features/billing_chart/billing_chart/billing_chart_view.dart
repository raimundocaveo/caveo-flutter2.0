import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';

import '../../../support/components/legend.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import 'billing_chart_view_controller.dart';

abstract class BillingChartViewModeProtocol with ChangeNotifier {
  void refresh();
  bool isLoading();
  String currentDate();
  String getAmount(int index);
  List<Color> get listColors;
  Map<String, double> get dataMap;
}

class BillingChartView extends StatelessWidget {
  final BillingChartProtocol viewModel;

  const BillingChartView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Expanded(
      flex: 7,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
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
                          Text(viewModel.currentDate(), style: ApplicationTypography.segoeSemiBoldBlue14),
                        ],
                      )
                    ],
                  ),
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Column(
                      children: [
                        const Image(image: AssetImage(Constants.imCardPath)),
                        const SizedBox(height: 20),
                        Text(
                          viewModel.getAmount(1),
                          style: ApplicationTypography.segoeSemiBoldDarkGray(22),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          l10n.billedLabel,
                          style: ApplicationTypography.segoeSemiBoldGray(16),
                        ),
                      ],
                    ),
                    PieChart(
                      chartRadius: 250,
                      ringStrokeWidth: 15,
                      chartLegendSpacing: 20,
                      initialAngleInDegree: 90,
                      chartType: ChartType.ring,
                      dataMap: viewModel.dataMap,
                      colorList: viewModel.listColors,
                      animationDuration: const Duration(seconds: 2),
                      emptyColor: ApplicationColors.waterGray02,
                      legendOptions: const LegendOptions(
                        showLegends: false,
                        showLegendsInRow: true,
                      ),
                      chartValuesOptions: const ChartValuesOptions(
                        decimalPlaces: 2,
                        showChartValues: false,
                        chartValueBackgroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Legend(color: ApplicationColors.green),
                      const SizedBox(width: 8),
                      Text(l10n.billedLabel),
                      const SizedBox(width: 8),
                      const Legend(color: ApplicationColors.yellow),
                      const SizedBox(width: 8),
                      Text(l10n.notBilledLabel)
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
}
