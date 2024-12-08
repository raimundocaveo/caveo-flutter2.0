import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../taxes/models/overdue_taxes.dart';

class PendingTaxItem extends StatelessWidget {
  final OverdueTaxes tax;
  final void Function(int taxId)? onPressed;

  const PendingTaxItem({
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
        splashColor: AppColors.baseBlue01.withOpacity(0.1),
        highlightColor: AppColors.baseBlue01.withOpacity(0.05),
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
          child: Row(
            children: [
              Container(
                width: 1,
                height: 35,
                margin: const EdgeInsets.only(right: 8.0),
                decoration: BoxDecoration(
                  color: AppColors.baseBlue01,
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
                          style: AppFonts.golosTextMedium(
                              14, AppColors.baseGrayTitle),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Vencimento ${DateFormat('dd/MM/yyyy').format(tax.deadline)}',
                          style: AppFonts.golosTextRegular(
                              12, AppColors.baseGreySubtitle),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Text(
                      'R\$ ${tax.value.toStringAsFixed(2)}',
                      style: AppFonts.golosTextRegular(
                          14, AppColors.baseGrayTitle),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
