import 'package:flutter/material.dart';

import '../../../shared/components/card_button.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';

abstract class InvoiceItemViewModelProtocol {
  String get monthAbbr;
  String get monthAndYearLabel;
  String get invoiceValue;

  void didTapInvoiceItem();
}

class InvoiceItemView extends StatelessWidget {
  final InvoiceItemViewModelProtocol viewModel;

  const InvoiceItemView({
    super.key,
    required this.viewModel,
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
        color: ApplicationColors.black66,
      ),
      onPressed: viewModel.didTapInvoiceItem,
    );
  }
}
