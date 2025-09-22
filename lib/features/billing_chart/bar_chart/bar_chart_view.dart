import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../support/components/legend.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/localize.dart';
import '../models/bar_chart_billing.dart';

abstract class BarChartViewModelProtocol {
  bool get isVisible;
  String get totalBilling;
  List<BarChartBilling> get listBarGroups;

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

    return Column(
      children: [
        Text(
          l10n.homeViewTotalInvoiceChartLabel,
          style: AppFonts.golosTextSemiBold(12, AppColors.grey),
        ),
        Text(
          viewModel.totalBilling,
          style: AppFonts.golosTextSemiBold(24, AppColors.darkGrey),
        ).placeholder(isLoading: viewModel.isVisible),
        const SizedBox(height: 8),
        Expanded(
          child: SingleChildScrollView(
            clipBehavior: Clip.none,
            scrollDirection: Axis.horizontal,
            child: Align(
              child: SizedBox(
                width: 52.0 * viewModel.listBarGroups.length,
                child: BarChart(
                  BarChartData(
                    barTouchData: BarTouchData(
                      touchTooltipData: BarTouchTooltipData(
                        tooltipRoundedRadius: 30,
                        tooltipBgColor: ApplicationColors.lightGrey03,
                        getTooltipItem: (_, __, bar, section) {
                          return BarTooltipItem(
                            viewModel.currencyBilling(bar.toY),
                            AppFonts.golosTextRegular(14, AppColors.darkGrey),
                            children: [
                              TextSpan(
                                text: viewModel.sectionTooltipLabel(section),
                                style: AppFonts.golosTextMedium(14, AppColors.darkGrey),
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
                    alignment: BarChartAlignment.center, // Centers the bars
                    gridData: FlGridData(show: false),
                    borderData: FlBorderData(show: false),
                  ),
                ),
              ),
            ),
          ),
        ),

        Legend(
          label: l10n.issuedInvoicesLabel,
          color: ApplicationColors.green,
        ),
      ],
    );
  }

  Widget _bottomTitles(double value, TitleMeta meta) {
    return SideTitleWidget(
      space: 10,
      axisSide: meta.axisSide,
      child: Text(
        viewModel.shortMonth(value),
        style: AppFonts.golosTextSemiBold(10, AppColors.darkGrey),
      ),
    );
  }

  BarChartGroupData _makeGroupData(int x, double y1, double y2) {
    return BarChartGroupData(
      x: x,
      barsSpace: 10,
      barRods: [
        BarChartRodData(
          toY: y2,
          color: ApplicationColors.transparent,
          width: 1,
        ),
        BarChartRodData(
          toY: y2,
          color: ApplicationColors.green,
          width: 10,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
        ),
        BarChartRodData(
          toY: y2,
          color: ApplicationColors.transparent,
          width: 1,
        ),
      ],
    );
  }
}
