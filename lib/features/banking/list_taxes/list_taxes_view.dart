import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/cupertino_sliding_segemented_control.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../models/taxes.dart';
import 'screens/tax_overdue_list_view.dart';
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
  TaxesListEnum get selectedSegment;
  List<BankingTaxes?> get overdueTaxes;
  List<BankingTaxes?> get pendingTaxes;
  String get totalBalance;
  String get totalTaxesPaid;

  void setLoadingState(bool isLoading);
  void setSelectedSegment(TaxesListEnum value);
  Future<void> loadData();
}

class ListTaxesView extends StatelessWidget {
  final ListTaxesViewModelProtocol viewModel;

  const ListTaxesView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: DefaultNewScaffold(
        title: 'Pagamento de Impostos',
        body: RefreshIndicator(
          onRefresh: viewModel.loadData,
          child: AnimatedBuilder(
            animation: viewModel,
            builder: (_, __) {
              if (viewModel.isLoading) return const LoadingPlaceholder();

              return Consumer<ListTaxesViewModelProtocol>(
                builder: (context, viewModel, _) {
                  return ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      SegmentedControls(viewModel: viewModel),

                      const SizedBox(height: 16),

                      _renderContent(viewModel.selectedSegment),
                      
                      _renderAction().visibility(actionVisibility(viewModel.selectedSegment)),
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16), 
      child: SafeArea(
        child: RoundedButton(
          onPressed: () {},
          label: 'Recalcular impostos',
        ),
      ),
    );
  }

  StatelessWidget _renderContent(selectedSegment) {
    switch (selectedSegment) {
      case TaxesListEnum.vencidos:
        return TaxOverdueListView(viewModel: viewModel);
      case TaxesListEnum.mesAtual:
        return TaxPendingListView(viewModel: viewModel);
      case TaxesListEnum.pagos:
        return TaxOverdueListView(viewModel: viewModel);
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
