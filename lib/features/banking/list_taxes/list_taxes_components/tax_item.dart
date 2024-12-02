import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

enum TaxStatus {
  pendente,
  vencido,
  aguardandoAprovacao,
  pago,
  processando,
  none
}

class TaxItem extends StatelessWidget {
  final String title;
  final DateTime deadline;
  final double value;
  final TaxStatus status;
  final VoidCallback? onPressed; // Make onPressed nullable

  const TaxItem({
    super.key,
    required this.title,
    required this.deadline,
    required this.value,
    required this.status,
    this.onPressed, // onPressed is now optional
  });

  @override
  Widget build(BuildContext context) {
    Color borderColor;
    switch (status) {
      case TaxStatus.pendente:
      case TaxStatus.processando:
        borderColor = AppColors.blue;
        break;
      case TaxStatus.vencido:
        borderColor = AppColors.red;
        break;
      default:
        borderColor = AppColors.transparent;
    }

    return GestureDetector(
      onTap: onPressed, // Will only be triggered if onPressed is not null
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
                    title.toUpperCase(),
                    style:
                        AppFonts.golosTextMedium(14, AppColors.baseGrayTitle),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Vencimento ${DateFormat('dd/MM/yyyy').format(deadline)}',
                    style: AppFonts.golosTextRegular(
                        12, AppColors.baseGreySubtitle),
                  ),
                ],
              ),
            ),
            Text(
              NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$')
                  .format(value),
              style: AppFonts.golosTextMedium(14, AppColors.baseGrey),
            ),
          ],
        ),
      ),
    );
  }
}
