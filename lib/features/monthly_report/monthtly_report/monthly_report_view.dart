import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/list_view_item.dart';
import '../../../support/components/month_selector.dart';
import '../../../support/components/row_bottom.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../componets/row_card_item.dart';

abstract class MonthlyReportViewModelProtocol extends ChangeNotifier {
  String get year;
  String get month;
  bool get isLoading;
  String get totalInvoice;
  String get totalTaxes;
  String get historyLabel;
  String get totalExpenses;
  String get totalLiquid;
  String get dividends;
  String get proLabore;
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
      title: l10n.monthlyReportTitle,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return ListView(
            padding: EdgeInsets.symmetric(
                horizontal: Tokens.spacing.s20, vertical: Tokens.spacing.s8),
            children: [
              Align(
                child: MonthSelector(
                  labelColor: Tokens.colors.neutralDark.s500,
                  outlineColor: Tokens.colors.neutralDark.s500,
                  monthName: viewModel.month,
                  onTap: viewModel.didTapSelectMonth,
                ).placeholder(isLoading: viewModel.isLoading),
              ),
              SizedBox(height: Tokens.spacing.s24),
              Center(
                child: Text(
                  l10n.monthlyReportTotalLabel,
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.neutralDark.s500,
                  ),
                ),
              ).placeholder(isLoading: viewModel.isLoading),
              const SizedBox(height: 4),
              Center(
                child: Text(
                  viewModel.totalLiquid,
                  style: AppFonts.golosTextSemiBold(24, AppColors.darkGrey),
                ),
              ).placeholder(isLoading: viewModel.isLoading),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: ResumeReportItem(
                      title: l10n.monthlyReportProfitLabel,
                      subtitle: viewModel.dividends,
                      isLoading: viewModel.isLoading,
                      tooltipMessage: l10n.monthlyReportProfitMessage,
                    ).placeholder(isLoading: viewModel.isLoading),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: ResumeReportItem(
                      title: l10n.monthlyReportWageLabel,
                      subtitle: viewModel.proLabore,
                      isLoading: viewModel.isLoading,
                      tooltipMessage: l10n.monthlyReportWageMessage,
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
                    tooltipMessage: l10n.monthlyReportBillIssuedMessage,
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
                    tooltipMessage: l10n.monthlyReportTaxMessage,
                  )
                ],
              ),
              const SizedBox(height: 40),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  viewModel.historyLabel,
                  style: AppFonts.golosTextSemiBold(12, AppColors.grey),
                ).placeholder(isLoading: viewModel.isLoading),
              ),
              const SizedBox(height: 24),
              ListView.separated(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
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
