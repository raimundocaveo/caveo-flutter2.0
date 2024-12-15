import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../support/components/cupertino_sliding_segemented_control.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../models/taxes.dart';
import 'list_taxes_statuses_views/tax_current_month_view.dart';
import 'list_taxes_statuses_views/tax_overdue_view.dart';
import 'list_taxes_statuses_views/tax_paid_view.dart';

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
        return 'Em Aberto';
      case TaxesListEnum.pagos:
        return 'Pagos';
    }
  }
}

abstract class ListTaxesViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get isRecalculatingTaxes;
  String get monthName;
  String get balance;
  Future<void> reloadData();
  void onPressRecalculatingTaxes();
  void onPressPayingTaxes();
  void onPressTax(int taxId);
  void onTapSelectMonth();

  TaxesListEnum get selectedSegment;
  void setSelectedSegment(TaxesListEnum value);

  List<BankingTaxes>? get overdueTaxes;
  List<BankingTaxes>? get pendingTaxes;
  List<BankingTaxes>? get paidTaxes;

  String get totalPaidTaxesThisMonth;
  String get totalPendingTaxesThisMonth;
  String get missingToPay;
}

class ListTaxesView extends StatelessWidget {
  final ListTaxesViewModelProtocol viewModel;

  const ListTaxesView({super.key, required this.viewModel});

  Widget _buildSegmentContent(TaxesListEnum segment) {
    switch (segment) {
      case TaxesListEnum.vencidos:
        return TaxOverdueView(
          loading: viewModel.isRecalculatingTaxes,
          onPress: viewModel.onPressRecalculatingTaxes,
          onTaxPress: viewModel.onPressTax,
          taxes: viewModel.overdueTaxes ?? [],
          balance: viewModel.balance
        );
      case TaxesListEnum.mesAtual:
        return TaxCurrentMonthView(
            onPress: viewModel.onPressPayingTaxes,
            onTaxPress: viewModel.onPressTax,
            taxes: viewModel.pendingTaxes ?? [],
            totalPaid: viewModel.totalPaidTaxesThisMonth,
            totalPending: viewModel.totalPendingTaxesThisMonth,
            missingToPay: viewModel.missingToPay,
            balance: viewModel.balance);
      case TaxesListEnum.pagos:
        return TaxPaidView(
            taxes: viewModel.paidTaxes ?? [],
            onTaxPress: viewModel.onPressTax,
            onTapSelectMonth: viewModel.onTapSelectMonth,
            monthName: viewModel.monthName,
            totalPaidTaxes: 'R\$ 0,00');
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: DefaultNewScaffold(
        title: 'Pagamento de Impostos',
        body: RefreshIndicator(
          onRefresh: () => viewModel.reloadData(),
          child: LayoutBuilder(
            builder: (_, constraints) {
              return AnimatedBuilder(
                animation: viewModel,
                builder: (_, __) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Consumer<ListTaxesViewModelProtocol>(
                    builder: (context, viewModel, _) {
                      return Column(
                        children: [
                          Center(
                            child: SegmentedControl<TaxesListEnum>(
                              groupValue: viewModel.selectedSegment,
                              onValueChanged: (value) {
                                if (value != null) {
                                  viewModel.setSelectedSegment(value);
                                }
                              },
                              children: {
                                for (var type in TaxesListEnum.values)
                                  type: Text(type.label),
                              },
                              padding:
                                  const EdgeInsets.symmetric(vertical: 16.0),
                              defaultBackgroundColor: AppColors.transparent,
                            ),
                          ),
                          const SizedBox(height: 16.0),
                          Expanded(
                            child:
                                _buildSegmentContent(viewModel.selectedSegment),
                          ),
                        ],
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
