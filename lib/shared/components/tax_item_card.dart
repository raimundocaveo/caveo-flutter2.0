import 'package:flutter/material.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';

class TaxColorMap {
  static const Map<String, Color> statusColor = {
    'Vencido': AppColors.secondaryError,  
  };
}

class TaxItemCard extends StatelessWidget {
  final String title;
  final String value;
  final String status;
  final String deadline;

  const TaxItemCard({
    super.key,
    required this.title,
    required this.value,
    required this.status,
    required this.deadline,
  });

  @override
   Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(
            color: TaxColorMap.statusColor[status] ?? Colors.transparent, 
            width: 2,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppFonts.golosTextRegular(14, AppColors.greyHight),
              ),
              Text(
                status,
                style: AppFonts.golosTextRegular(12, AppColors.grey),
              ),
            ],
          ),
          const SizedBox(width: 4),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: AppFonts.golosTextRegular(14, AppColors.greyHight),
              ),
              Text(
                deadline,
                style: AppFonts.golosTextRegular(12, AppColors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
