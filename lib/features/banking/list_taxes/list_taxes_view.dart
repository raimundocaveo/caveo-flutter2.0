import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../design-system/tokens.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/components/custom_sliding_segemented_control.dart' show CustomSegmentedControl;
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../models/taxes.dart';
import '../tax_simulator/FAQ/faq_view.dart';
import 'screens/tax_overdue_list_view.dart';
import 'screens/tax_paid_list_view.dart';
import 'screens/tax_pending_list_view.dart';

enum TaxesListEnum {
  em_aberto,
  vencidos,
  pagos,
}

extension TaxesListEnumExtension on TaxesListEnum {
  String get label {
    switch (this) {
      case TaxesListEnum.em_aberto:
        return 'Todos em Aberto';
      case TaxesListEnum.vencidos:
        return 'Vencidos';
      case TaxesListEnum.pagos:
        return 'Pagos';
    }
  }
}

abstract class ListTaxesViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get isPayingTaxes;
  bool get isRecalculatingTaxes;
  TaxesListEnum get selectedSegment;
  List<BankingTaxes?> get overdueTaxes;
  List<BankingTaxes?> get pendingTaxes;
  List<BankingTaxes?> get paidTaxes;
  String get totalBalance;
  String get totalTaxesPaid;
  String get totalTaxesPending;
  String get totalTaxesPaidAndPending;
  String get monthName;
  bool get userHasActiveBankingAccount;

  LoadingNotifier get loadingNotifier;

  void setSelectedSegment(TaxesListEnum value);
  void onTapSelectMonth();
  void onPressTax(int taxId);
  Future<void> loadData();
  Future<void> recalculateTaxes();
  void alertRecalculateTaxes();
  Future<void> payPendingTaxes();
  
}

class ListTaxesView extends StatelessWidget {
  final ListTaxesViewModelProtocol viewModel;

  const ListTaxesView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ListTaxesViewModelProtocol>.value(
      value: viewModel,
      child: DefaultNewScaffold(
        title: 'Tributos',
        body: RefreshIndicator(
          onRefresh: viewModel.loadData,
          child: AnimatedBuilder(
            animation: viewModel.loadingNotifier,
            builder: (_, __) {
              if (viewModel.isLoading) return const LoadingPlaceholder();

              return Consumer<ListTaxesViewModelProtocol>(
                builder: (context, viewModel, _) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                          padding: EdgeInsets.only(
                              left: Tokens.spacing.s24,
                              right: Tokens.spacing.s24,
                              top: Tokens.spacing.s24),
                        child: 
                        Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              text: 'Total em aberto',
                                  style: Tokens.typography.paragraph02Bold
                                      .copyWith(
                                    color: Tokens.colors.neutralDark.s500,
                                  ),
                                ),
                              ),
                          RichText(
                            text: TextSpan(
                              text: viewModel.totalTaxesPending,
                                  style: Tokens.typography.paragraph02Bold
                                      .copyWith(
                                    color: Tokens.colors.neutralDark.s500,
                                    fontSize: 32,
                                  ),
                                ),
                              ),
                              SizedBox(height: Tokens.spacing.s4),
                          _renderValueInfoText(),
                              SizedBox(height: Tokens.spacing.s4),
                          _renderTotalPaidText(),
                              SizedBox(height: Tokens.spacing.s8),
                          _renderPaymentAction().visibility(viewModel.userHasActiveBankingAccount),
                              SizedBox(height: Tokens.spacing.s16),
                              Text(
                          'Tributos',
                                style:
                                    Tokens.typography.paragraph02Bold.copyWith(
                                  color: Tokens.colors.neutralDark.s700,
                                ),
                        ),
                        ],
                      )
                      ),
                      SegmentedControls(viewModel: viewModel),   
                      SizedBox(height: Tokens.spacing.s16),                   
                      Expanded(
                        child: ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: [
                            _renderContent(viewModel.selectedSegment),                     
                          ],
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
        floatingActionButton: faqButton(context),
      ),
    );
  }

  Widget faqButton(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: const Size(0, 0),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      onPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const FaqPage()),
        );
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.help_outline,
            size: 16,
            color: Tokens.colors.neutral.s600,
          ),
          SizedBox(width: Tokens.spacing.s4),
          Text(
            'Entenda seus tributos',
            style: Tokens.typography.heading02Bold.copyWith(
              color: Tokens.colors.neutral.s600,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _renderValueInfoText() {
    if (viewModel.totalTaxesPaidAndPending == viewModel.totalTaxesPaid) {
      return const SizedBox();
    }
    return RichText(
      text: TextSpan(
        text: '* Este valor não inclui juros e taxas dos tributos vencidos',
        style: Tokens.typography.paragraph02Regular.copyWith(
          color: Tokens.colors.neutralDark.s400,
          fontSize: 12,
        ),
      ),
    );
  }
  
  Widget _renderTotalPaidText() {
    if ((viewModel.totalTaxesPaidAndPending == viewModel.totalTaxesPaid) && viewModel.totalTaxesPaidAndPending != 0.toDouble().toMoney()) {
      return RichText(
            text: TextSpan(
              text: '🎉 Você pagou todos seus tributos em aberto',
          style: Tokens.typography.paragraph02Regular.copyWith(
            color: Tokens.colors.brandGreen.s600,
          ),
            ),
          );
    }

    return const SizedBox();
  }

  Widget _renderPaymentAction() {
    if ((viewModel.totalTaxesPaidAndPending == 0.toDouble().toMoney()) || (viewModel.totalTaxesPaidAndPending == viewModel.totalTaxesPaid)) {
      return const SizedBox();
    }

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              text: 'Saldo em conta: ',
              style: Tokens.typography.paragraph02Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
              children: [
                TextSpan(
                  text: viewModel.totalBalance,
                    style: Tokens.typography.paragraph02Regular.copyWith(
                      color: Tokens.colors.neutralDark.s500,
                    )
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: IntrinsicWidth(
              child: RoundedButton(
                onPressed: viewModel.payPendingTaxes,
                label: 'Pagar',
                loading: viewModel.isPayingTaxes,
                disabled: viewModel.isPayingTaxes,
              ),
            ),
          ),
        ]
      )
    );
  }

  Widget _renderInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: RichText(
        text: TextSpan(
          text: 'Saldo disponível de ',
          style: Tokens.typography.paragraph02Regular.copyWith(
            color: Tokens.colors.neutralDark.s500,
          ),
          children: [
            TextSpan(
              text: viewModel.totalBalance,
              style: Tokens.typography.paragraph02Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  StatelessWidget _renderContent(selectedSegment) {
    switch (selectedSegment) {
      case TaxesListEnum.em_aberto:
        return TaxPendingListView(viewModel: viewModel);
      case TaxesListEnum.vencidos:
        return TaxOverdueListView(viewModel: viewModel);
      case TaxesListEnum.pagos:
        return TaxPaidListView(viewModel: viewModel);
      default:
        throw Exception('Invalid segment');
    }
  }

  bool actionVisibility(selectedSegment) {
    switch (selectedSegment) {
      case TaxesListEnum.em_aberto:
        return viewModel.pendingTaxes.isNotEmpty;
      case TaxesListEnum.vencidos:
        return viewModel.overdueTaxes.isNotEmpty;
      case TaxesListEnum.pagos:
        return viewModel.paidTaxes.isNotEmpty;
      default:
        throw Exception('Invalid segment');    
    }
  }
  
}

class SegmentedControls extends StatelessWidget {
  final ListTaxesViewModelProtocol viewModel;

  const SegmentedControls({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: CustomSegmentedControl<TaxesListEnum>(
        groupValue: viewModel.selectedSegment,
        children: _buildSegmentChildren(),
        onValueChanged: _onValueChanged,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
      ),
    );
  }

Map<TaxesListEnum, Widget> _buildSegmentChildren() {
  return TaxesListEnum.values.asMap().map(
        (index, type) => MapEntry(
          type,
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: Text(
              type.label,
              style: AppFonts.golosTextRegular(
                11,
                viewModel.selectedSegment == type
                    ? AppColors.blueHight
                    : AppColors.baseGreySubtitle,
              ),
            ),
          ),
        ),
      );
}

  void _onValueChanged(TaxesListEnum? value) {
    if (value == null) return;

    viewModel.setSelectedSegment(value);
  }
}
