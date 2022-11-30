import 'package:flutter/material.dart';

import '../../../support/components/list_view_item.dart';
import '../../../support/components/row_bottom.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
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

  void didTapTax();
  void didTapRevenue();
  void didTapExpenses();
  void didTapSelectMonth();
  String titleItemListViewt(int index);
  String percentItemListView(int index);
  String amountItemListView(int index);
}

class MonthlyReportView<ViewModel extends MonthlyReportViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const MonthlyReportView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return CustomScrollView(
            slivers: [
              SliverAppBar(
                collapsedHeight: 320,
                expandedHeight: 200,
                centerTitle: true,
                title: Text(l10n.monthlyReportTitle),
                flexibleSpace: FlexibleSpaceBar(
                  background: MonthlyReportAppBar(
                    year: viewModel.year,
                    month: viewModel.month,
                    isLoading: viewModel.isLoading,
                    netRevenue: viewModel.totalInvoice,
                    onTap: viewModel.didTapSelectMonth,
                    bottomDescription: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ResumeReportItem(
                          title: l10n.profitLabel,
                          subtitle: viewModel.dividends,
                          isLoading: viewModel.isLoading,
                        ),
                        ResumeReportItem(
                          title: l10n.salaryLabel,
                          subtitle: viewModel.proLabore,
                          isLoading: viewModel.isLoading,
                        ),
                      ],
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
                      const SizedBox(height: 26),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          RowCardItem(
                            isLoading: viewModel.isLoading,
                            accentColor: viewModel.accentColor,
                            onTap: viewModel.didTapRevenue,
                            iconPath: Constants.icSheetPaymentPath,
                            title: l10n.avenueLabel,
                            value: viewModel.totalLiquid,
                            colorValue: ApplicationColors.green,
                          ),
                          const SizedBox(width: 20),
                          RowCardItem(
                            isLoading: viewModel.isLoading,
                            accentColor: viewModel.accentColor,
                            onTap: viewModel.didTapTax,
                            title: l10n.totalTaxes,
                            value: viewModel.totalTaxes,
                            iconPath: Constants.icSheetBillPath,
                            colorValue: ApplicationColors.baseBlue02,
                          ),
                          const SizedBox(width: 20),
                          RowCardItem(
                            isLoading: viewModel.isLoading,
                            accentColor: viewModel.accentColor,
                            onTap: viewModel.didTapExpenses,
                            title: l10n.expensesLabel,
                            value: viewModel.totalExpenses,
                            iconPath: Constants.icExpensesPath,
                            colorValue: ApplicationColors.lightRed,
                          )
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Divider(),
                      const SizedBox(height: 12),
                      Text(
                        viewModel.historyLabel,
                        style: ApplicationTypography.segoeSemiBold(16, ApplicationColors.darkGray),
                      ).placeholder(isLoading: viewModel.isLoading),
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
                            subTitle: viewModel.percentItemListView(index),
                            value: viewModel.amountItemListView(index),
                          );
                        },
                      ).placeholder(
                        isLoading: viewModel.isLoading,
                        height: 200,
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
