import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../support/components/legend.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';
import '../models/bar_chart_billing.dart';

abstract class BarChartViewModelProtocol extends ChangeNotifier {
  List<BarChartBilling> get listBarGroups;
  String get totalBilling;
  String shortMonth(double month);
  String currencyBilling(double value);
  String sectionTooltipLabel(int section);
}

class BarChartView<ViewModel extends BarChartViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const BarChartView({super.key, required this.viewModel});

  List<BarChartGroupData> get showingBarGroups {
    return viewModel.listBarGroups.map((e) => _makeGroupData(e.month, e.duty, e.billing)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.totalBillingTitle,
                style: ApplicationTypography.segoeRegularLightGray01(16),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            viewModel.totalBilling,
            style: ApplicationTypography.segoeSemiBold(26, ApplicationColors.darkGray),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: SingleChildScrollView(
              clipBehavior: Clip.none,
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: viewModel.listBarGroups.length * 50,
                child: BarChart(
                  BarChartData(
                    barTouchData: BarTouchData(
                      touchTooltipData: BarTouchTooltipData(
                        tooltipRoundedRadius: 30,
                        tooltipBgColor: ApplicationColors.lightGray03,
                        getTooltipItem: (_, __, bar, section) {
                          return BarTooltipItem(
                            viewModel.currencyBilling(bar.toY),
                            ApplicationTypography.poppinsRegularDarkGray(14),
                            children: [
                              TextSpan(
                                text: viewModel.sectionTooltipLabel(section),
                                style: ApplicationTypography.poppinsMediumDarkGray(14),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    titlesData: FlTitlesData(
                      show: true,
                      rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      topTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: _bottomTitles,
                          reservedSize: 40,
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                    barGroups: showingBarGroups,
                    alignment: BarChartAlignment.start,
                    gridData: FlGridData(show: false),
                    borderData: FlBorderData(show: false),
                  ),
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Legend(
                label: l10n.dutyLabel,
                color: ApplicationColors.baseBlue02,
              ),
              Legend(
                label: l10n.totalBillingLabel,
                color: ApplicationColors.green,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _bottomTitles(double value, TitleMeta meta) {
    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 10,
      child: Text(
        viewModel.shortMonth(value),
        style: ApplicationTypography.segoeSemiBoldDarkGray(14),
      ),
    );
  }

  BarChartGroupData _makeGroupData(int x, double y1, double y2) {
    const leftBarColor = ApplicationColors.baseBlue02;
    const rightBarColor = ApplicationColors.green;

    return BarChartGroupData(
      barsSpace: 5,
      x: x,
      barRods: [
        BarChartRodData(
          toY: 0,
          color: rightBarColor,
          width: 4,
        ),
        BarChartRodData(
          toY: y1,
          color: leftBarColor,
          width: 10.0,
        ),
        BarChartRodData(
          toY: y2,
          color: rightBarColor,
          width: 14.0,
        ),
        BarChartRodData(
          toY: 0,
          color: rightBarColor,
          width: 4,
        ),
      ],
    );
  }
}
