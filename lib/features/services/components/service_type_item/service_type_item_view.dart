import 'package:flutter/material.dart';

import '../../../../shared/components/card_button.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

abstract class ServiceTypeItemViewModelProtocol {
  String get monthAbbr;
  String get monthAndYearLabel;
  String get invoiceValue;
  String get firstDayOfMonthFormatted;
  String get lastDayOfMonthFormatted;
}

class ServiceTypeItemView extends StatelessWidget {
  final ServiceTypeItemViewModelProtocol viewModel;
  final void Function(Map<String, dynamic> args) onPressed;

  const ServiceTypeItemView({
    super.key,
    required this.viewModel,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return CardButton(
      icon: Text(
        viewModel.monthAbbr,
        style: AppFonts.golosTextSemiBold(14, AppColors.baseBlue01),
      ),
      labelText: viewModel.monthAndYearLabel,
      subtitleText: viewModel.invoiceValue,
      subtitleColor: AppColors.blue01,
      trailing: const Icon(
        Icons.chevron_right,
        color: AppColors.lightGrey04,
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
