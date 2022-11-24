import 'package:flutter/material.dart';

import '../../../support/components/list_view_item.dart';
import '../../../support/components/row_bottom.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/constants.dart';
import '../componets/monthly_report_appbar.dart';
import '../componets/row_card_item.dart';

abstract class MonthlyReportViewModelProtocol extends ChangeNotifier {
  String get year;
  String get month;
  bool get isLoading;
  String get dividends;
  String get proLabore;
  String get totalInvoice;
  String get totalTaxes;
  String get historyLabel;
  String get totalExpenses;
  String get totalLiquid;
  int get listViewLength;
  Color get accentColor;
  int get accentColorInt;

  void didTapTax();
  void didTapRevenue();
  void didTapExpenses();
  void didTapSelectMonth();
  String titleItemListViewt(int index);
  String percentItemListViewt(int index);
  String valueItemListView(int index);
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
                expandedHeight: 200,
                centerTitle: true,
                title: const Text('Relatorio Mensal'),
                flexibleSpace: FlexibleSpaceBar(
                  background: MonthlyReportAppBar(
                    onTap: viewModel.didTapSelectMonth,
                    year: viewModel.year,
                    month: viewModel.month,
                    netRevenue: viewModel.totalInvoice,
                    bottomDescription: RowBottom(
                      trailing: 'Lucro',
                      valueTrailing: viewModel.dividends,
                      leading: 'Salário',
                      valueLeading: viewModel.proLabore,
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          RowCardItem(
                            accentColor: viewModel.accentColor,
                            onTap: viewModel.didTapRevenue,
                            iconPath: Constants.icSheetPaymentPath,
                            title: 'Receita',
                            value: viewModel.totalLiquid,
                            colorValue: ApplicationColors.green,
                          ),
                          RowCardItem(
                            accentColor: viewModel.accentColor,
                            onTap: viewModel.didTapTax,
                            title: 'Tributos totais',
                            value: viewModel.totalTaxes,
                            iconPath: Constants.icSheetBillPath,
                            colorValue: ApplicationColors.baseBlue02,
                          ),
                          RowCardItem(
                            accentColor: viewModel.accentColor,
                            onTap: viewModel.didTapExpenses,
                            title: 'Despesas',
                            value: viewModel.totalExpenses,
                            iconPath: Constants.icExpensesPath,
                            colorValue: ApplicationColors.lightRed,
                          ),
                        ],
                      ),
                      const Divider(),
                      const SizedBox(height: 10),
                      Text(
                        viewModel.historyLabel,
                        style: ApplicationTypography.segoeSemiBold(16, ApplicationColors.darkGray),
                      ),
                      const SizedBox(height: 16),
                      ListView.separated(
                        shrinkWrap: true,
                        padding: const EdgeInsets.all(0),
                        itemCount: viewModel.listViewLength,
                        physics: const NeverScrollableScrollPhysics(),
                        separatorBuilder: (_, __) {
                          return const Divider();
                        },
                        itemBuilder: (_, index) {
                          return ListViewItem(
                            accentColor: viewModel.accentColor,
                            title: viewModel.titleItemListViewt(index),
                            subTitle: viewModel.percentItemListViewt(index),
                            value: viewModel.valueItemListView(index),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
