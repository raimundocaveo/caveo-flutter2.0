import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../../shared/components/card_button.dart';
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
        style: Tokens.typography.paragraph01Regular.copyWith(
          color: Tokens.colors.brand.s700,
        ), 
      ),
      labelText: viewModel.monthAndYearLabel,
      subtitleText: viewModel.invoiceValue,
      subtitleColor: Tokens.colors.brand.s700,
      trailing: const Icon(
        Icons.chevron_right,
        color: ApplicationColors.black66,
      ),
      onPressed: viewModel.didTapInvoiceItem,
    );
  }
}
