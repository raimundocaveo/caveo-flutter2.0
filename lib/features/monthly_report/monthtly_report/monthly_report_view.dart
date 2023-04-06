import 'package:flutter/material.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/list_view_item.dart';
import '../../../support/components/month_selector.dart';
import '../../../support/components/row_bottom.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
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

    return DefaultNewScaffold(
      toolbarHeight: 120,
      title: l10n.monthlyReportTitle,
      appBarButton: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return SizedBox(
            height: 25,
            width: 120,
            child: MonthSelector(
              monthName: viewModel.month,
              onTap: viewModel.didTapSelectMonth,
            ).placeholder(isLoading: viewModel.isLoading),
          );
        },
      ),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              const SizedBox(height: 20),
              Center(
                child: Text(
                  l10n.monthlyReportTotalMessage,
                  style: ApplicationTypography.poppinsMedium(12, ApplicationColors.lightGrey02),
                ),
              ).placeholder(isLoading: viewModel.isLoading),
              const SizedBox(height: 4),
              Center(
                child: Text(
                  viewModel.totalLiquid,
                  style: ApplicationTypography.poppinsSemiBold(24, ApplicationColors.blackColor),
                ),
              ).placeholder(isLoading: viewModel.isLoading),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: ResumeReportItem(
                      title: l10n.profitLabel,
                      subtitle: viewModel.dividends,
                      isLoading: viewModel.isLoading,
                    ).placeholder(isLoading: viewModel.isLoading),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: ResumeReportItem(
                      title: l10n.salaryLabel,
                      subtitle: viewModel.proLabore,
                      isLoading: viewModel.isLoading,
                    ).placeholder(isLoading: viewModel.isLoading),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              Row(
                children: [
                  RowCardItem(
                    isLoading: viewModel.isLoading,
                    accentColor: viewModel.accentColor,
                    onTap: viewModel.didTapRevenue,
                    iconPath: Constants.icPaperMoneyPath,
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
                    iconPath: Constants.icDocumentPath,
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
              const SizedBox(height: 40),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  viewModel.historyLabel,
                  style: ApplicationTypography.poppinsSemiBold(12, ApplicationColors.grey),
                ).placeholder(isLoading: viewModel.isLoading),
              ),
              const SizedBox(height: 24),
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
          );
        },
      ),
    );
  }
}
