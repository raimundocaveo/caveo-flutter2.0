import 'package:flutter/material.dart';
import 'package:flutter_svg_icons/flutter_svg_icons.dart';

import '../../../../design-system/tokens.dart';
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
        const SizedBox(height: 8),
        _renderList(),
      ],
    );
  }

  Widget _renderList() {
    if(viewModel.pendingTaxes.isEmpty) {
      return _renderEmptyList();
    }

    final groupedTaxes = viewModel.pendingTaxes
      .whereType<BankingTaxes>()
      .fold<Map<BankingTaxStatus, List<BankingTaxes>>>({}, (map, tax) {
    map.putIfAbsent(tax.status, () => []).add(tax);
    return map;
  });
    final isOn = viewModel.isAutomaticPaymentOn;

    return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: groupedTaxes.entries.map((entry) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: buildStatusText(entry.key),
          ),
          Column(
            children: entry.value
                .map((tax) => BankingTaxItem(
                      tax: tax,
                      onPressed: (taxId) => viewModel.onPressTax(taxId),
                        isAutomaticPaymentOn: isOn,
                    ))
                .toList(),
          ),
        ],
      );
    }).toList(),
  );
}

Widget buildStatusText(BankingTaxStatus status) {
    final isOn = viewModel.isAutomaticPaymentOn;

    if (status == BankingTaxStatus.pending && isOn) {
      return Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: 'A vencer',
              style: Tokens.typography.paragraph02Regular.copyWith(
                color: Tokens.colors.neutral.s500,
                fontWeight: FontWeight.w600,
              ),
            ),
            TextSpan(
              text: ' ⦁ Em débito automático',
              style: Tokens.typography.paragraph02Regular.copyWith(
                color: Tokens.colors.success.s600,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    }

    return Text(
      _getStatusLabel(status),
      style: Tokens.typography.paragraph02Regular.copyWith(
        color: Tokens.colors.neutral.s500,
      ),
    );
  }

  String _getStatusLabel(BankingTaxStatus status) {
    final isOn = viewModel.isAutomaticPaymentOn;

    switch (status) {
      case BankingTaxStatus.paid:
        return 'Pagos';
      case BankingTaxStatus.pending:
        return isOn ? 'A vencer ⦁ Em débito automático' : 'A vencer';
      case BankingTaxStatus.expired:
        return 'Vencidos';
      default:
        return 'Outros';
    }
  }

  Widget _renderEmptyList() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 24),
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SvgIcon(
            icon: SvgIconData(Constants.icDocumentSingle),
            size: 48,
            color: AppColors.baseGrayWithOpactity,
          ),
          const SizedBox(height: 16),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: 'Sem tributos pendentes no momento',
              style: AppFonts.golosTextMedium(16, AppColors.baseGrey),
            ),
          ),
          const SizedBox(height: 8),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: 'Se houver tributos disponíveis, eles serão exibidos aqui para consulta e pagamento.',
              style: AppFonts.golosTextMedium(16, AppColors.baseGrayWithOpactity),
            ),
          ),
        ],
      ),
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
