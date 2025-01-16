import 'package:flutter/material.dart';

import '../../../../support/components/month_selector.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../models/taxes.dart';
import '../components/banking_tax_item.dart';
import '../list_taxes_view.dart';

class TaxPaidListView extends StatelessWidget {
  final ListTaxesViewModelProtocol viewModel;

  const TaxPaidListView({ super.key, required this.viewModel });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: MonthSelector(
            monthName: viewModel.monthName,
            onTap: viewModel.onTapSelectMonth,
            labelColor: AppColors.baseGrayTitle,
            outlineColor: AppColors.baseGreySubtitle,
          )
        ),

        const SizedBox(height: 24),

        _renderList(),
      ],
    );
  }

  Widget _renderList() {
    if(viewModel.paidTaxes.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Text(
          'Nenhum imposto pago este mês.',
          style: AppFonts.golosTextRegular(17, AppColors.baseGrey),
        )
      );
    }
        
    return Column(
      children: viewModel.paidTaxes
        .whereType<BankingTaxes>()
        .map((tax) => BankingTaxItem(
          tax: tax,
          onPressed: (taxId) => viewModel.onPressTax(taxId),
        ))
        .toList(),
    );
  }
}
