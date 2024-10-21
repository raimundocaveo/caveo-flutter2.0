import 'package:flutter/material.dart';

import '../../../models/tax.dart';
import '../../../shared/components/alert_message.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/components/month_selector.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/placeholders/text_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../monthly_report/componets/row_card_item.dart';
import '../components/selectable_tax_item/selectable_tax_item_view.dart';
import '../components/tax_item/tax_item_view.dart';

abstract class MonthTaxesViewModelProtocol with ChangeNotifier {
  String get year;
  bool get isLoading;
  bool get hasSupportLink;
  String get monthName;
  bool get isSelectable;
  Color get statusColor;
  bool get anyTaxHaveBeenSelected;
  String get totalTaxes;
  String get totalPaidTaxes;
  String get totalPendingTaxes;
  String get totalWaitingTaxes;
  String get taxListTitle;
  bool get isTaxRecalculating;
  List<TaxItemViewModelProtocol> get taxesViewModels;
  List<SelectableTaxItemViewModelProtocol> get selectableTaxesViewModels;
  bool get hasExpiredTaxes;

  void didTapPaid();
  void didTapPending();
  void didTapWaiting();
  void didTapCancel();
  void didTapSupportLink();
  Future<void> onRefresh();
  void didTapTax(String id);
  void didTapUpdateStatus();
  void didTapMonthSelector();
  void didSelectTax(int taxId);
  void didTapSaveStatusUpdate();
  void recalculateTaxes();
  bool verifyCurrentStatus(TaxStatus taxstatus);
  void tapExpiredTaxes();
}

class MonthTaxesView extends StatelessWidget {
  final MonthTaxesViewModelProtocol viewModel;

  const MonthTaxesView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.taxes,
      toolbarHeight: 120,
      appBarButton: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return SizedBox(
            height: 28,
            child: MonthSelector(
              monthName: viewModel.monthName,
              onTap: viewModel.didTapMonthSelector,
            ).placeholder(isLoading: viewModel.isLoading),
          );
        },
      ),
      body: RefreshIndicator(
        onRefresh: viewModel.onRefresh,
        child: DefaultScrollView(
          hasScrollBody: true,
          child: AnimatedBuilder(
            animation: viewModel,
            builder: (_, __) {
              if (viewModel.isLoading) return const LoadingPlaceholder();

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20).visibility(
                      viewModel.hasExpiredTaxes,
                    ),
                    AlertMessage(
                      title: 'Atenção',
                      message: 'Você possui pagamentos pendentes! Clique aqui para ver suas pendências e recalcular os impostos vencidos.',
                      onTap: viewModel.tapExpiredTaxes,
                    ).visibility(
                      viewModel.hasExpiredTaxes,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      l10n.monthTaxesTotalTaxesLabel,
                      style:
                          AppFonts.golosTextRegular(12, AppColors.lightGrey02),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      viewModel.totalTaxes,
                      style: AppFonts.golosTextRegular(28, AppColors.black),
                    ),
                    const SizedBox(height: 32),
                    Column(
                      children: [
                        Row(
                          children: [
                            RowCardItem(
                              accentColor: accentColor,
                              onTap: viewModel.didTapPending,
                              title: l10n.monthTaxesOpenedLabel,
                              value: viewModel.totalPendingTaxes,
                              iconPath: Constants.icDocumentPath,
                              colorValue: AppColors.yellow,
                            ),
                            const SizedBox(width: 20),
                            RowCardItem(
                              accentColor: accentColor,
                              onTap: viewModel.didTapWaiting,
                              title: l10n.monthTaxesWaitingLabel,
                              value: viewModel.totalWaitingTaxes,
                              iconPath: Constants.icExpensesPath,
                              colorValue: AppColors.baseBlue02,
                              tooltipMessage:
                                  l10n.monthlyReportProcessingMessage,
                            ),
                            const SizedBox(width: 20),
                            RowCardItem(
                              accentColor: accentColor,
                              onTap: viewModel.didTapPaid,
                              iconPath: Constants.icPaperMoneyPath,
                              title: l10n.monthTaxesPaidLabel,
                              value: viewModel.totalPaidTaxes,
                              colorValue: AppColors.green,
                            )
                          ],
                        ),
                        const SizedBox(height: 16),
                        Visibility(
                          visible: viewModel.hasSupportLink,
                          child: GestureDetector(
                            onTap: viewModel.didTapSupportLink,
                            child: Container(
                              margin: const EdgeInsets.all(12),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.blueHight),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'Como calculo meus tributos?',
                                style: AppFonts.golosTextRegular(
                                    12, AppColors.blueHight),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        viewModel.taxListTitle,
                        style: AppFonts.golosTextSemiBold(12, AppColors.black),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Expanded(child: _taxesListWidget),
                    const SizedBox(height: 16),
                    _buttonTaxAction.visibility(
                      viewModel.verifyCurrentStatus(TaxStatus.pending),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Color get accentColor {
    if (viewModel.verifyCurrentStatus(TaxStatus.paid)) {
      return AppColors.green;
    }

    if (viewModel.verifyCurrentStatus(TaxStatus.pending)) {
      return AppColors.yellow;
    }

    return AppColors.baseBlue02;
  }

  int get _taxItemCount {
    if (viewModel.isSelectable)
      return viewModel.selectableTaxesViewModels.length;

    return viewModel.taxesViewModels.length;
  }

  void Function() get _recalculateTributes {
    return viewModel.recalculateTaxes;
  }

  Widget get _buttonTaxAction {
    if (viewModel.taxesViewModels.isEmpty) return const SizedBox.shrink();

    return RoundedButton(
      label: 'Recalcular Boletos Vencidos',
      onPressed: _recalculateTributes,
      flatBorderColor: AppColors.green,
      flatColor: viewModel.isSelectable ? AppColors.white : AppColors.green,
      flatTextColor: viewModel.isSelectable ? AppColors.green : AppColors.white,
      loading: viewModel.isTaxRecalculating,
      disabled: viewModel.isTaxRecalculating,
    );
  }

  Widget get _taxesListWidget {
    final l10n = Localize.instance.l10n;

    if (viewModel.isSelectable && viewModel.selectableTaxesViewModels.isEmpty) {
      return TextPlaceholder(
        title: l10n.alertAttentionTitle,
        message: l10n.monthTaxesUpdateStatusTaxInputHint,
      );
    }

    if (viewModel.taxesViewModels.isEmpty) {
      return TextPlaceholder(
        title: l10n.monthTaxesNoTaxesLabel,
        message: l10n.monthTaxesDoNotHaveSelectedTaxInputHint,
      );
    }

    return ListView.separated(
      itemCount: _taxItemCount,
      itemBuilder: _taxItemBuilder,
      separatorBuilder: _taxItemSeparatorBuilder,
    );
  }

  Widget _taxItemBuilder(BuildContext context, int index) {
    if (viewModel.isSelectable) {
      final taxViewModel = viewModel.selectableTaxesViewModels.elementAt(index);
      return SelectableTaxItemView(
          viewModel: taxViewModel, onPressed: viewModel.didSelectTax);
    }

    final taxViewModel = viewModel.taxesViewModels.elementAt(index);
    return TaxItemView(viewModel: taxViewModel, onPressed: viewModel.didTapTax);
  }

  Widget _taxItemSeparatorBuilder(context, index) {
    return const Divider();
  }
}
