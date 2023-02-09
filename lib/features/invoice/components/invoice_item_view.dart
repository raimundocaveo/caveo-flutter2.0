import 'package:flutter/material.dart';

import '../../../shared/components/card_button.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';

abstract class InvoiceItemViewModelProtocol {
  String get monthAbbr;
  String get monthLabel;
  String get invoiceValue;
  String get firstDayOfMonthFormatted;
  String get lastDayOfMonthFormatted;
}

class InvoiceItemView<ViewModel extends InvoiceItemViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;
  final void Function(Map<String, dynamic> args) onPressed;

  const InvoiceItemView({super.key, required this.viewModel, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return CardButton(
      icon: Text(
        viewModel.monthAbbr,
        style: ApplicationTypography.mesIcon,
      ),
      labelText: viewModel.monthLabel,
      trailing: Row(
        children: [
          Text(
            viewModel.invoiceValue,
            style: ApplicationTypography.segoeBold(16, ApplicationColors.baseBlue02),
          ),
          const Icon(
            Icons.chevron_right,
            size: 24.0,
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
