import 'package:flutter/material.dart';
import 'package:flutter_svg_icons/flutter_svg_icons.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../models/taxes.dart';
import '../components/banking_tax_item.dart';
import '../list_taxes_view.dart';

class TaxPendingListView extends StatelessWidget {
  final ListTaxesViewModelProtocol viewModel;

  const TaxPendingListView({ super.key, required this.viewModel });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _renderInfo(),
        const SizedBox(height: 8),
        _renderList(),
      ],
    );
  }

  Widget _renderInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: RichText(
        text: TextSpan(
          text: 'Saldo disponível de ',
          style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
          children: [
            TextSpan(
              text: viewModel.totalBalance,
              style: AppFonts.golosTextMedium(12, AppColors.baseGrey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _renderList() {
    if(viewModel.pendingTaxes.isEmpty) {
      return _renderEmptyList();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24), 
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  text: 'Você ainda deve pagar ',
                  style: AppFonts.golosTextRegular(16, AppColors.baseGrey),
                  children: [
                    TextSpan(
                      text: viewModel.totalTaxesPending,
                      style: AppFonts.golosTextMedium(16, AppColors.baseGrey),
                    ),
                    TextSpan(
                      text: ' em impostos neste mês',
                      style: AppFonts.golosTextRegular(16, AppColors.baseGrey),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              RichText(
                text: TextSpan(
                  text: 'Você já pagou ',
                  style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
                  children: [
                    TextSpan(
                      text: viewModel.totalTaxesPaid,
                      style: AppFonts.golosTextMedium(12, AppColors.baseGrey),
                    ),
                    TextSpan(
                      text: ' de ',
                      style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
                    ),
                    TextSpan(
                      text: viewModel.totalTaxesPaidAndPending,
                      style: AppFonts.golosTextMedium(12, AppColors.baseGrey),
                    ),
                  ],
                ),
              )
            ],
          )
        ),

        const SizedBox(height: 24),

        ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: viewModel.pendingTaxes.length,
          itemBuilder: (_, index) {
            final tax = viewModel.pendingTaxes[index];

            if(tax is BankingTaxes) {
              return BankingTaxItem(tax: tax, onPressed: (taxId) => viewModel.onPressTax(taxId));
            }

            return const SizedBox();
          },
        ),
      ],
    );
  }

  Widget _renderEmptyList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          RichText(
            text: TextSpan(
              text: 'Fique Tranquilo! ',
              style: AppFonts.golosTextMedium(16, AppColors.baseGrey),
              children: [
                TextSpan(
                  text: 'Não existem impostos em aberto no momento.',
                  style: AppFonts.golosTextRegular(16, AppColors.baseGrey),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _renderTotalPaidInfo(),
          const SizedBox(height: 16),
          Text(
            'Avisaremos quando novos pagamento estiverem disponíveis!',
            style: AppFonts.golosTextMedium(16, AppColors.baseGrey),
          )
        ],
      ),
    );
  }

  Widget _renderTotalPaidInfo() {
    return Container(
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
                  const TextSpan(text: 'Este mês você pagou '),
                  TextSpan(
                    text: viewModel.totalTaxesPaid,
                    style: AppFonts.golosTextMedium(14, AppColors.greyHight),
                ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
