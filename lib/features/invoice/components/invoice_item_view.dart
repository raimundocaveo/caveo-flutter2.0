import 'package:flutter/material.dart';

import '../../../shared/components/card_button.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';

abstract class InvoiceItemViewModelProtocol {
  String get monthAbbr;
  String get monthAndYearLabel;
  String get invoiceValue;
  String get firstDayOfMonthFormatted;
  String get lastDayOfMonthFormatted;
}

class InvoiceItemView extends StatelessWidget {
  final InvoiceItemViewModelProtocol viewModel;
  final void Function(Map<String, dynamic> args) onPressed;

  const InvoiceItemView({super.key, required this.viewModel, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return CardButton(
      icon: Text(
        viewModel.monthAbbr,
        style: AppFonts.golosTextSemiBold(14, AppColors.baseBlue02),
      ),
      labelText: viewModel.monthAndYearLabel,
      trailing: Row(
        children: [
          Text(
            viewModel.invoiceValue,
            style: AppFonts.golosTextBold(16, AppColors.baseBlue02),
          ),
          const Icon(
            Icons.chevron_right,
            color: ApplicationColors.black66,
          ),
        ],
      ),
      onPressed: () => onPressed(
        //TODO : Remove Map when we have new InvoiceMainView
        {
          'data_emissao_before': viewModel.firstDayOfMonthFormatted,
          'data_emissao_after': viewModel.lastDayOfMonthFormatted,
        },
      ),
    );
  }
}
