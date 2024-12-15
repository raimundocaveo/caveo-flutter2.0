import 'package:flutter/material.dart';

import '../../../../shared/components/rounded_button.dart';
import '../../../../support/components/month_selector.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../models/taxes.dart';
import '../list_taxes_components/paid_tax_item.dart';

class TaxPaidView extends StatelessWidget {
  final List<BankingTaxes> taxes;
  final String totalPaidTaxes;
  final void Function(int taxId)? onTaxPress;
  final void Function() onTapSelectMonth;
  final String monthName;

  const TaxPaidView(
      {super.key,
      required this.taxes,
      required this.totalPaidTaxes,
      required this.onTapSelectMonth,
      this.onTaxPress,
      required this.monthName});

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
                  onTapSelectMonth: onTapSelectMonth,
                  monthName: monthName,
                )
              : const EmptyTaxView(),
        ),
      ],
    );
  }
}

class TaxListView extends StatelessWidget {
  final List<BankingTaxes> taxes;
  final String totalPaidTaxes;
  final void Function(int taxId)? onPress;
  final void Function() onTapSelectMonth;
  final String monthName;

  const TaxListView(
      {super.key,
      required this.taxes,
      required this.totalPaidTaxes,
      required this.onTapSelectMonth,
      required this.monthName,
      this.onPress});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
            child: MonthSelector(
          monthName: monthName,
          onTap: onTapSelectMonth,
          labelColor: AppColors.baseGrayTitle,
          outlineColor: AppColors.baseGreySubtitle,
        )),
        const SizedBox(height: 24.0),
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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: RichText(
            text: TextSpan(
              style: AppFonts.golosTextRegular(17, AppColors.baseGrey),
              children: const [
                TextSpan(
                  text: 'Nenhum imposto foi pago neste mês.',
                ),
              ],
            ),
          ),
        ),
        const Spacer(),
        const SizedBox(height: 28.0),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0), 
          child: SafeArea(
            child: RoundedButton(
              onPressed: () {},
              label: 'Voltar',
            ),
          ),
        ),
      ],
    );
  }
}
