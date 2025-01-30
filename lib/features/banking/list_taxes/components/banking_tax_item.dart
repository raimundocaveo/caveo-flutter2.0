import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../models/taxes.dart';

class BankingTaxItem extends StatelessWidget {
  final BankingTaxes tax;
  final void Function(int taxId)? onPressed;

  const BankingTaxItem({
    super.key,
    required this.tax,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onPressed?.call(tax.id),
        splashColor: _renderStatusColor().withOpacity(0.1),
        highlightColor: _renderStatusColor().withOpacity(0.05),
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 24.0),
          child: Row(
            children: [
              Container(
                width: 1,
                height: 35,
                margin: const EdgeInsets.only(right: 8.0),
                decoration: BoxDecoration(
                  color: _renderStatusColor(),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tax.category.toUpperCase(),
                          style: AppFonts.golosTextMedium(14, AppColors.baseGrayTitle),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _renderDescriptionText(),
                          style: AppFonts.golosTextRegular(12, AppColors.baseGrayTitle),
                        ),
                      ],
                    ),
                    const Spacer(),
                    _renderRight(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _renderDescriptionText() {
    switch (tax.status) {    
      case BankingTaxStatus.paid:
        return 'Pago em ${tax.paymentDate != null ? DateFormat('dd/MM/yyyy').format(tax.paymentDate!) : ''}';
      case BankingTaxStatus.pending:
        return 'Vencimento em ${DateFormat('dd/MM/yyyy').format(tax.deadline)}';
      case BankingTaxStatus.expired:
        return 'Vencido em ${DateFormat('dd/MM/yyyy').format(tax.deadline)}';
      default:
        return 'Vencimento em ${DateFormat('dd/MM/yyyy').format(tax.deadline)}';
    }
  }

  Widget _renderRight() {
    if (tax.status == BankingTaxStatus.expired) {
      return const SizedBox();
    }

    return Text(
      tax.value.toDouble().toMoney(),
      style: AppFonts.golosTextRegular(14, AppColors.baseGrayTitle),
    );
  }

  Color _renderStatusColor() {
    switch (tax.status) {
      case BankingTaxStatus.paid:
        return AppColors.green;
      case BankingTaxStatus.pending:
      case BankingTaxStatus.waiting:
        return AppColors.blueHight;
      case BankingTaxStatus.expired:
        return AppColors.red;
      default:
        return AppColors.green;
    }
  }
}
