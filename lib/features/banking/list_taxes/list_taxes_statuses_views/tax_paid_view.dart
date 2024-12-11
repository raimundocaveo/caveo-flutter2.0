import 'package:flutter/material.dart';

import '../../../../shared/components/rounded_button.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../taxes/models/overdue_taxes.dart';
import '../list_taxes_components/paid_tax_item.dart';

class TaxPaidView extends StatelessWidget {
  final List<OverdueTaxes> taxes;
  final String totalPaidTaxes;
  final void Function(int taxId)? onTaxPress;

  const TaxPaidView(
      {super.key,
      required this.taxes,
      required this.totalPaidTaxes,
      this.onTaxPress});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: taxes.isNotEmpty
              ? TaxListView(
                  taxes: taxes,
                  totalPaidTaxes: totalPaidTaxes,
                  onPress: onTaxPress,
                )
              : const EmptyTaxView(),
        ),
      ],
    );
  }
}

class TaxListView extends StatelessWidget {
  final List<OverdueTaxes> taxes;
  final String totalPaidTaxes;
  final void Function(int taxId)? onPress;

  const TaxListView(
      {super.key,
      required this.taxes,
      required this.totalPaidTaxes,
      this.onPress});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: taxes.map((tax) {
                return PaidTaxItem(
                    tax: tax,
                    onPressed: (taxId) {
                      onPress?.call(taxId);
                    });
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}

class EmptyTaxView extends StatelessWidget {
  const EmptyTaxView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: AppFonts.golosTextRegular(17, AppColors.baseGrey),
            children: const [
              TextSpan(
                text: 'Nenhum imposto foi pago neste mês.',
              ),
            ],
          ),
        ),
        const Spacer(),
        const SizedBox(height: 28.0),
        SafeArea(
          child: RoundedButton(
            onPressed: () {},
            label: 'Voltar',
          ),
        ),
      ],
    );
  }
}
