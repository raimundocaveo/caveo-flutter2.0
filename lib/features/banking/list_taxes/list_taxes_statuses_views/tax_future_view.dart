import 'package:flutter/material.dart';

import '../../../../shared/components/rounded_button.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../models/provisioned_taxes.dart';
import '../list_taxes_components/provisioned_tax_item.dart';

class TaxFutureView extends StatelessWidget {
  final List<ProvisionedTaxes> taxes;
  final String totalProvisionedTaxes;

  const TaxFutureView(
      {super.key, required this.taxes, required this.totalProvisionedTaxes});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _AvailableBalanceWidget(),
          const SizedBox(height: 12.0),
          Expanded(
            child: taxes.isNotEmpty
                ? TaxListView(
                    taxes: taxes,
                    totalProvisionedTaxes: totalProvisionedTaxes,
                  )
                : const EmptyTaxView(),
          ),
        ],
      ),
    );
  }
}

class _AvailableBalanceWidget extends StatelessWidget {
  const _AvailableBalanceWidget();

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
        children: [
          const TextSpan(
            text: 'Saldo disponível de ',
          ),
          TextSpan(
            text: 'R\$0,00',
            style: AppFonts.golosTextMedium(12, AppColors.greyHight),
          ),
        ],
      ),
    );
  }
}

class TaxListView extends StatelessWidget {
  final List<ProvisionedTaxes> taxes;
  final String totalProvisionedTaxes;

  const TaxListView(
      {super.key, required this.taxes, required this.totalProvisionedTaxes});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: AppFonts.golosTextRegular(17, AppColors.baseGrey),
            children: [
              const TextSpan(
                text: 'Já existem ',
              ),
              TextSpan(
                text: totalProvisionedTaxes,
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
                text: 'R\$50,00',
                style: AppFonts.golosTextMedium(12, AppColors.greyHight),
              ),
              const TextSpan(
                text: ' de ',
              ),
              TextSpan(
                text: 'R\$750,00',
                style: AppFonts.golosTextMedium(12, AppColors.greyHight),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28.0),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: taxes.map((tax) {
                return ProvisionedTaxItem(tax: tax, onPressed: () {});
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
                text:
                    'No momento não existem impostos previstos para o próximo mês.',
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
                text: 'R\$50,00',
                style: AppFonts.golosTextMedium(12, AppColors.greyHight),
              ),
              const TextSpan(
                text: ' de ',
              ),
              TextSpan(
                text: 'R\$750,00',
                style: AppFonts.golosTextMedium(12, AppColors.greyHight),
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
