import 'package:flutter/material.dart';

import '../../../support/components/list_view_item.dart';
import '../../../support/components/row_bottom.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/row_card_item.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../componets/monthly_report_appbar.dart';
import '../models/description_report.dart';

abstract class MonthlyReportViewModelProtocol extends ChangeNotifier {
  String get year;
  String get month;
  bool get isLoading;
  String get dividends;
  String get proLabore;
  String get totalInvoice;
  String get totalExpenses;
  String get totalLiquid;
  List<DescriptionReport> get revenueList;
}

class MonthlyReportView<ViewModel extends MonthlyReportViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const MonthlyReportView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
          animation: viewModel,
          builder: (context, snapshot) {
            if (viewModel.isLoading) return const LoadingPlaceholder();

            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  collapsedHeight: 320,
                  expandedHeight: 300,
                  title: const Text('Relatorio Mensal'),
                  flexibleSpace: FlexibleSpaceBar(
                    background: MonthlyReportAppBar(
                      year: viewModel.year,
                      month: viewModel.month,
                      netRevenue: viewModel.totalInvoice,
                      bottomDescription: RowBottom(
                        trailing: 'Dividendos',
                        valueTrailing: viewModel.dividends,
                        leading: 'Pró-Labore',
                        valueLeading: viewModel.proLabore,
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            RowCardItem(
                              iconPath: Constants.icSheetPaymentPath,
                              title: 'Receita',
                              value: viewModel.totalLiquid,
                              colorValue: ApplicationColors.green,
                            ),
                            RowCardItem(
                              title: 'Tributos totais',
                              value: viewModel.dividends,
                              iconPath: Constants.icSheetBillPath,
                              colorValue: ApplicationColors.baseBlue02,
                            ),
                            RowCardItem(
                              title: 'Despesas',
                              value: viewModel.totalExpenses,
                              iconPath: Constants.icExpensesPath,
                              colorValue: ApplicationColors.lightRed,
                            ),
                          ],
                        ),
                        ListView.separated(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: viewModel.revenueList.length,
                          separatorBuilder: (_, __) {
                            return const Divider();
                          },
                          itemBuilder: (_, index) {
                            return ListViewItem(
                              title: viewModel.revenueList[index].name,
                              subTitle: viewModel.revenueList[index].name,
                              value: viewModel.revenueList[index].value.toString(),
                            );
                          },
                        )
                      ],
                    ),
                  ),
                )
              ],
            );
          }),
    );
  }
}
