import 'package:flutter/material.dart';
import 'package:flutter_svg_icons/flutter_svg_icons.dart';
import '../../../../shared/components/rounded_button.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../models/taxes.dart';
import '../list_taxes_components/pending_tax_item.dart';

class TaxCurrentMonthView extends StatelessWidget {
  final bool loading;
  final VoidCallback onPress;
  final void Function(int taxId)? onTaxPress;
  final List<BankingTaxes> taxes;
  final String totalPaid;
  final String totalPending;
  final String missingToPay;
  final String balance;

  const TaxCurrentMonthView(
      {super.key,
      this.loading = false,
      required this.taxes,
      required this.onPress,
      required this.onTaxPress,
      required this.totalPaid,
      required this.totalPending,
      required this.missingToPay,
      required this.balance});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: RichText(
            text: TextSpan(
              style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
              children: [
                const TextSpan(
                  text: 'Saldo disponível de ',
                ),
                TextSpan(
                  text: balance,
                  style: AppFonts.golosTextMedium(12, AppColors.greyHight),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12.0),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: _buildMissingToPay(),
        ),
        const SizedBox(height: 28.0),
        Expanded(
          child: SingleChildScrollView(
            child: Column(children: [
              for (var tax in taxes)
                PendingTaxItem(
                  tax: tax,
                  onPressed: onTaxPress,
                ),
            ]),
          ),
        ),
        const SizedBox(height: 28.0),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SafeArea(
            child: RoundedButton(
              onPressed: onPress,
              label: 'Pagar Todos Impostos',
              loading: loading,
              disabled: loading || taxes.isEmpty,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMissingToPay() {
    if (taxes.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Fique Tranquilo! ',
                  style: AppFonts.golosTextMedium(16, AppColors.baseGrey),
                ),
                TextSpan(
                  text: 'Não existem impostos em aberto no momento.',
                  style: AppFonts.golosTextRegular(16, AppColors.baseGrey),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),
          Container(
            padding: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(color: AppColors.baseGrayWithOpactity),
            ),
            child: Row(
              children: [
                const SvgIcon(
                  icon: SvgIconData(Constants.icMoneyBagPath),
                  size: 40.0,
                  color: AppColors.baseGrayWithOpactity,
                ),
                const SizedBox(width: 16.0),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: AppFonts.golosTextRegular(14, AppColors.baseGrey),
                      children: [
                        const TextSpan(
                          text: 'Este mês você pagou ',
                        ),
                        TextSpan(
                          text: totalPaid,
                          style:
                              AppFonts.golosTextMedium(14, AppColors.greyHight),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8.0),
              ],
            ),
          ),
          const SizedBox(height: 16.0),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text:
                      'Avisaremos quando novos pagamento estiverem disponíveis!',
                  style: AppFonts.golosTextMedium(16, AppColors.baseGrey),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: AppFonts.golosTextRegular(16, AppColors.baseGrey),
            children: [
              const TextSpan(
                text: 'Ainda falta pagar ',
              ),
              TextSpan(
                text: missingToPay,
                style: AppFonts.golosTextMedium(16, AppColors.baseGrey),
              ),
              const TextSpan(
                text: ' em impostos neste mês',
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
                text: totalPaid,
                style: AppFonts.golosTextMedium(12, AppColors.greyHight),
              ),
              const TextSpan(
                text: ' de ',
              ),
              TextSpan(
                text: totalPending,
                style: AppFonts.golosTextMedium(12, AppColors.greyHight),
              ),
            ],
          ),
        )
      ],
    );
  }
}
