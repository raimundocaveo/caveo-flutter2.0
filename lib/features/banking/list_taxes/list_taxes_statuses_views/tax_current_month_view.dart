import 'package:flutter/material.dart';
import '../../../../shared/components/rounded_button.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../list_taxes_components/tax_item.dart';

class TaxCurrentMonthView extends StatelessWidget {
  final bool loading;
  final VoidCallback onPress;

  const TaxCurrentMonthView(
      {super.key, this.loading = false, required this.onPress});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
              children: [
                const TextSpan(
                  text: 'Saldo disponível de ',
                ),
                TextSpan(
                  text: 'R\$500,00',
                  style: AppFonts.golosTextMedium(12, AppColors.greyHight),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12.0),
          RichText(
            text: TextSpan(
              style: AppFonts.golosTextRegular(17, AppColors.baseGrey),
              children: [
                const TextSpan(
                  text: 'Existem ',
                ),
                TextSpan(
                  text: 'R\$400,00',
                  style: AppFonts.golosTextMedium(17, AppColors.baseGrey),
                ),
                const TextSpan(
                  text: ' em impostos vencidos prontos para recalcular',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12.0),
          RichText(
            text: TextSpan(
              style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
              children: [
                const TextSpan(
                  text: 'Você já pagou ',
                ),
                TextSpan(
                  text: 'R\$250,00',
                  style: AppFonts.golosTextMedium(12, AppColors.greyHight),
                ),
                const TextSpan(
                  text: ' de ',
                ),
                TextSpan(
                  text: 'R\$500,00',
                  style: AppFonts.golosTextMedium(12, AppColors.greyHight),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28.0),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TaxItem(
                    title: 'INSS',
                    deadline: DateTime(2024, 4, 20),
                    value: 150.00,
                    status: TaxStatus.pendente,
                  ),
                  TaxItem(
                    title: 'IRRF',
                    deadline: DateTime(2024, 4, 30),
                    value: 200.00,
                    status: TaxStatus.pendente,
                  ),
                  TaxItem(
                    title: 'INSS',
                    deadline: DateTime(2024, 4, 20),
                    value: 150.00,
                    status: TaxStatus.pendente,
                  ),
                  TaxItem(
                    title: 'IRRF',
                    deadline: DateTime(2024, 4, 30),
                    value: 200.00,
                    status: TaxStatus.pendente,
                  ),
                  TaxItem(
                    title: 'INSS',
                    deadline: DateTime(2024, 4, 20),
                    value: 150.00,
                    status: TaxStatus.pendente,
                  ),
                  TaxItem(
                    title: 'IRRF',
                    deadline: DateTime(2024, 4, 30),
                    value: 200.00,
                    status: TaxStatus.pendente,
                  ),
                  TaxItem(
                    title: 'INSS',
                    deadline: DateTime(2024, 4, 20),
                    value: 150.00,
                    status: TaxStatus.pendente,
                  ),
                  TaxItem(
                    title: 'IRRF',
                    deadline: DateTime(2024, 4, 30),
                    value: 200.00,
                    status: TaxStatus.pendente,
                  ),
                  TaxItem(
                    title: 'INSS',
                    deadline: DateTime(2024, 4, 20),
                    value: 150.00,
                    status: TaxStatus.pendente,
                  ),
                  TaxItem(
                    title: 'IRRF',
                    deadline: DateTime(2024, 4, 30),
                    value: 200.00,
                    status: TaxStatus.pendente,
                  ),
                  TaxItem(
                    title: 'INSS',
                    deadline: DateTime(2024, 4, 20),
                    value: 150.00,
                    status: TaxStatus.pendente,
                  ),
                  TaxItem(
                    title: 'IRRF',
                    deadline: DateTime(2024, 4, 30),
                    value: 200.00,
                    status: TaxStatus.pendente,
                  ),
                  TaxItem(
                    title: 'INSS',
                    deadline: DateTime(2024, 4, 20),
                    value: 150.00,
                    status: TaxStatus.pendente,
                  ),
                  TaxItem(
                    title: 'IRRF',
                    deadline: DateTime(2024, 4, 30),
                    value: 200.00,
                    status: TaxStatus.pendente,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 28.0),
          SafeArea(
            child: RoundedButton(
              onPressed: onPress,
              label: 'Pagar Todos Impostos',
              loading: loading,
              disabled: loading,
            ),
          ),
        ],
      ),
    );
  }
}
