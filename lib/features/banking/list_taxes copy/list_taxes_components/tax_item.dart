import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../models/tax.dart';
import '../../../../support/extensions/date_time_formatter.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

class TaxItem extends StatelessWidget {
  final Tax tax;
  final VoidCallback? onPressed;

  const TaxItem({
    super.key,
    required this.tax,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    Color borderColor;
    switch (tax.status) {
      case TaxStatus.pending:
      case TaxStatus.processing:
        borderColor = AppColors.blue;
        break;
      case TaxStatus.expired:
        borderColor = AppColors.red;
        break;
      default:
        borderColor = AppColors.transparent;
    }

    return GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Container(
              width: 1,
              height: 35,
              margin: const EdgeInsets.only(right: 8.0),
              decoration: BoxDecoration(
                color: borderColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tax.type.toUpperCase() + tax.issuer.toUpperCase(),
                    style:
                        AppFonts.golosTextMedium(14, AppColors.baseGrayTitle),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Vencimento ${DateFormat('dd/MM/yyyy').format(tax.deadline.toDate() ?? DateTime.now())}',
                    style: AppFonts.golosTextRegular(
                        12, AppColors.baseGreySubtitle),
                  ),
                ],
              ),
            ),
            Text(
              NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$')
                  .format(tax.value),
              style: AppFonts.golosTextMedium(14, AppColors.baseGrey),
            ),
          ],
        ),
      ),
    );
  }
}
