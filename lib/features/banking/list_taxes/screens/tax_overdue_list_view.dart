import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../models/taxes.dart';
import '../components/banking_tax_item.dart';
import '../list_taxes_view.dart';

class TaxOverdueListView extends StatelessWidget {
  final ListTaxesViewModelProtocol viewModel;

  const TaxOverdueListView({ super.key, required this.viewModel });

  @override
  Widget build(BuildContext context) {
    if (viewModel.overdueTaxes.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Text(
          'Não existem impostos vencidos para exibir.',
          style: AppFonts.golosTextRegular(17, AppColors.baseGrey),
        ),
      );
    }

    return Column(
      children: viewModel.overdueTaxes
        .whereType<BankingTaxes>()
        .map((tax) => BankingTaxItem(
          tax: tax,
          onPressed: (taxId) => viewModel.onPressTax(taxId),
        ))
        .toList(),
    );
  }
}
