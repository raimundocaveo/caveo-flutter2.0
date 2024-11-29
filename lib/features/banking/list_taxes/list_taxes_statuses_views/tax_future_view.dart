import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../list_taxes_components/tax_item.dart';

class TaxFutureView extends StatelessWidget {
  const TaxFutureView({super.key});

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
                  text: 'R\$1.000,00',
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
                  text: 'Já existem ',
                ),
                TextSpan(
                  text: 'R\$300,00',
                  style: AppFonts.golosTextMedium(17, AppColors.baseGrey),
                ),
                const TextSpan(
                  text: ' em impostos previstos para pagamento no dia ',
                ),
                TextSpan(
                  text: '20/XX',
                  style: AppFonts.golosTextMedium(17, AppColors.baseGrey),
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
                  text: 'R\$100,00',
                  style: AppFonts.golosTextMedium(12, AppColors.greyHight),
                ),
                const TextSpan(
                  text: ' de ',
                ),
                TextSpan(
                  text: 'R\$300,00',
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
                    title: 'IRRF',
                    deadline: DateTime(2024, 4, 30),
                    value: 200.00,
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
                    title: 'IRRF',
                    deadline: DateTime(2024, 4, 30),
                    value: 200.00,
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
                    title: 'IRRF',
                    deadline: DateTime(2024, 4, 30),
                    value: 200.00,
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
                    title: 'IRRF',
                    deadline: DateTime(2024, 4, 30),
                    value: 200.00,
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
                    title: 'IRRF',
                    deadline: DateTime(2024, 4, 30),
                    value: 200.00,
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
        ],
      ),
    );
  }
}
