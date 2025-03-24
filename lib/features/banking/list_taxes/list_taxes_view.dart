import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/components/cupertino_sliding_segemented_control.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../models/taxes.dart';
import 'screens/tax_overdue_list_view.dart';
import 'screens/tax_paid_list_view.dart';
import 'screens/tax_pending_list_view.dart';

enum TaxesListEnum {
  vencidos,
  mesAtual,
  pagos,
}

extension TaxesListEnumExtension on TaxesListEnum {
  String get label {
    switch (this) {
      case TaxesListEnum.vencidos:
        return 'Vencidos';
      case TaxesListEnum.mesAtual:
        return 'Mês Atual';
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
        title: 'Impostos',
        body: RefreshIndicator(
          onRefresh: viewModel.loadData,
          child: AnimatedBuilder(
            animation: viewModel.loadingNotifier,
            builder: (_, __) {
              if (viewModel.isLoading) return const LoadingPlaceholder();

              return Consumer<ListTaxesViewModelProtocol>(
                builder: (context, viewModel, _) {
                  return Column(
                    children: [
                      SegmentedControls(viewModel: viewModel),
                      
                      const SizedBox(height: 16).visibility(viewModel.selectedSegment != TaxesListEnum.vencidos),

                      Expanded(
                        child: ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: [
                            _renderContent(viewModel.selectedSegment),                     
                          ],
                        ),
                      ),
                      
                      SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _renderAction(),
                        )
                      ).visibility(actionVisibility(viewModel.selectedSegment)),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _renderAction() {
    switch (viewModel.selectedSegment) {
      case TaxesListEnum.vencidos:
        return RoundedButton(
          onPressed: viewModel.alertRecalculateTaxes,
          label: 'Recalcular impostos',
          loading: viewModel.isRecalculatingTaxes,
          disabled: viewModel.isRecalculatingTaxes,
        );
      case TaxesListEnum.mesAtual:
        return RoundedButton(
          onPressed: viewModel.payPendingTaxes,
          label: 'Pagar impostos',
          loading: viewModel.isPayingTaxes,
          disabled: viewModel.isPayingTaxes,
        ).visibility(viewModel.userHasActiveBankingAccount);
      default:
        return const SizedBox();
    }
  }

  StatelessWidget _renderContent(selectedSegment) {
    switch (selectedSegment) {
      case TaxesListEnum.vencidos:
        return TaxOverdueListView(viewModel: viewModel);
      case TaxesListEnum.mesAtual:
        return TaxPendingListView(viewModel: viewModel);
      case TaxesListEnum.pagos:
        return TaxPaidListView(viewModel: viewModel);
      default:
        throw Exception('Invalid segment');
    }
  }

  bool actionVisibility(selectedSegment) {
    switch (selectedSegment) {
      case TaxesListEnum.vencidos:
        return viewModel.overdueTaxes.isNotEmpty;
      case TaxesListEnum.mesAtual:
        return viewModel.pendingTaxes.isNotEmpty;
      case TaxesListEnum.pagos:
        return viewModel.overdueTaxes.isNotEmpty;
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
      child: Center(
        child: SegmentedControl<TaxesListEnum>(
          groupValue: viewModel.selectedSegment,
          onValueChanged: _onValueChanged,
          children: _buildSegmentChildren(),
          defaultBackgroundColor: AppColors.transparent,
        ),
      ),
    );
  }

  Map<TaxesListEnum, Widget> _buildSegmentChildren() {
    return TaxesListEnum.values.asMap().map(
          (index, type) => MapEntry(
            type,
            Text(
              type.label,
              style: AppFonts.golosTextRegular(
                11,
                viewModel.selectedSegment == type
                    ? AppColors.white
                    : AppColors.baseGreySubtitle,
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
