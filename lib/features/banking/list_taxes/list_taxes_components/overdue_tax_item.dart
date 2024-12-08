import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../taxes/models/overdue_taxes.dart';

class OverdueTaxItem extends StatelessWidget {
  final OverdueTaxes tax;
  final void Function(int taxId)? onPressed;

  const OverdueTaxItem({
    super.key,
    required this.tax,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onPressed?.call(tax.id),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            // Red border line
            Container(
              width: 1,
              height: 35,
              margin: const EdgeInsets.only(right: 8.0),
              decoration: BoxDecoration(
                color: AppColors.red,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // Tax details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tax.category.toUpperCase(),
                    style:
                        AppFonts.golosTextMedium(14, AppColors.baseGrayTitle),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Vencimento ${DateFormat('dd/MM/yyyy').format(tax.deadline)}',
                    style: AppFonts.golosTextRegular(
                        12, AppColors.baseGreySubtitle),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
