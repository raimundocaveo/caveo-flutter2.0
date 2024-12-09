import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../support/components/cupertino_sliding_segemented_control.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../taxes/models/overdue_taxes.dart';
import '../models/provisioned_taxes.dart';
import 'list_taxes_statuses_views/tax_current_month_view.dart';
import 'list_taxes_statuses_views/tax_future_view.dart';
import 'list_taxes_statuses_views/tax_overdue_view.dart';

enum TaxesListEnum {
  vencidos,
  mesAtual,
  previstos,
}

extension TaxesListEnumExtension on TaxesListEnum {
  String get label {
    switch (this) {
      case TaxesListEnum.vencidos:
        return 'Vencidos';
      case TaxesListEnum.mesAtual:
        return 'Em Aberto';
      case TaxesListEnum.previstos:
        return 'Previstos';
    }
  }
}

abstract class ListTaxesViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get isRecalculatingTaxes;
  Future<void> reloadData();
  void onPressRecalculatingTaxes();
  void onPressPayingTaxes();
  void onPressTax(int taxId);

  TaxesListEnum get selectedSegment;
  void setSelectedSegment(TaxesListEnum value);

  List<OverdueTaxes>? get overdueTaxes;
  List<OverdueTaxes>? get pendingTaxes;

  List<ProvisionedTaxes>? get provisionedTaxes;

  String get totalProvisionedTaxes;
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
        );
      case TaxesListEnum.mesAtual:
        return TaxCurrentMonthView(
            onPress: viewModel.onPressPayingTaxes,
            onTaxPress: viewModel.onPressTax,
            taxes: viewModel.pendingTaxes ?? [],
            totalPaid: viewModel.totalPaidTaxesThisMonth,
            totalPending: viewModel.totalPendingTaxesThisMonth,
            missingToPay: viewModel.missingToPay);
      case TaxesListEnum.previstos:
        return TaxFutureView(
            taxes: viewModel.provisionedTaxes ?? [],
            totalProvisionedTaxes: viewModel.totalProvisionedTaxes);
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
                          // Use a single child scroll view to allow scrollable content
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
