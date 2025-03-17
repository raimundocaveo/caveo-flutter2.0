import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../support/components/banking_legend.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../components/billing_pie_chart.dart';

abstract class BillingChartViewModeProtocol {
  bool get isVisible;
  String get getAmount;
  bool get hasNotAmount;
  bool get isRequestedPosition;
  List<bool> get isSelectedCharts;
  double get balance;
  double get totalIssuedInvoices;

  bool get userHasActiveBankingAccount;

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
        ),
      ];
    }

    final total = viewModel.balance + viewModel.totalIssuedInvoices;
    if (total == 0) return null;

    return [
      PieChartSectionData(
        value: 1,
        radius: 10,
        showTitle: false,
        color: viewModel.isRequestedPosition ? AppColors.chartGreen : AppColors.chartYellow,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          children: [
            Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.lightGrey03,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: viewModel.userHasActiveBankingAccount
                    ? ToggleButtons(
                        fillColor: AppColors.transparent,
                        borderColor: AppColors.transparent,
                        splashColor: AppColors.transparent,
                        selectedBorderColor: AppColors.transparent,
                        isSelected: viewModel.isSelectedCharts,
                        borderRadius: BorderRadius.circular(25),
                        onPressed: viewModel.didTapSelectChart,
                        children: [
                          BankingLegend(
                            circleRadius: 12,
                            label: 'Saldo Total',
                            color: viewModel.isRequestedPosition ? AppColors.chartGreen : AppColors.lightGrey04,
                            filledColor: viewModel.isRequestedPosition
                                ? AppColors.white
                                : AppColors.lightGrey03,
                          ),
                          BankingLegend(
                            circleRadius: 12,
                            label: 'Notas Fiscais',
                            color: viewModel.isRequestedPosition ? AppColors.lightGrey04 : AppColors.chartYellow,
                            filledColor: viewModel.isRequestedPosition
                                ? AppColors.lightGrey03
                                : AppColors.white,
                          ),
                        ],
                      )
                    : Container(
                        width: 140,
                        alignment: Alignment.center,
                        child: BankingLegend(
                          circleRadius: 12,
                          label: 'Notas Fiscais',
                          color: AppColors.chartYellow,
                          filledColor: viewModel.isRequestedPosition
                              ? AppColors.lightGrey03
                              : AppColors.white,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 16),

            Flexible(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Stack( 
                      alignment: Alignment.center,                     
                      children: [
                        BillingPieChart(sections: _sectionsChart),
                        Column(
                          mainAxisSize: MainAxisSize.min, // Ensures content is centered
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              viewModel.getAmount,
                              style: AppFonts.golosTextMedium(22, AppColors.chartGrey),
                            ).placeholder(isLoading: viewModel.isVisible),
                            const SizedBox(height: 4),
                            Text(
                              viewModel.isRequestedPosition ? 'Saldo da conta' : 'Notas emitidas no mês',
                              style: AppFonts.golosTextMedium(12, AppColors.chartGreySubtitle),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ),
          ],
        );
      },
    );
  }
}
