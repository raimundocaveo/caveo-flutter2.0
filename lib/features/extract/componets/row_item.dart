import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';

class RowItem extends StatelessWidget {
  final String date;
  final String price;
  final String title;
  final bool isExpenses;
  final bool hasNotProcessed;

  const RowItem({
    super.key,
    this.hasNotProcessed = false,
    required this.date,
    required this.price,
    required this.title,
    required this.isExpenses,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      minLeadingWidth: 5,
      horizontalTitleGap: 8,
      leading: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _selectIcon(),
        ],
      ),
      title: Text(
        title,
        style: AppFonts.golosTextMedium(
          14,
          AppColors.darkGrey,
        ),
      ),
      trailing: Text(
        price,
        style: AppFonts.golosTextMedium(
          14,
          AppColors.darkGrey,
        ),
      ),
      subtitle: Text(
        date,
        style: AppFonts.golosTextMedium(
          12,
          AppColors.lightGrey02,
        ),
      ),
    );
  }

  Widget _selectIcon() {
    if (hasNotProcessed) {
      return SvgPicture.asset(Constants.icClockPath);
    }
    if (isExpenses) {
      return SvgPicture.asset(Constants.icArrowDownPath);
    }
    return SvgPicture.asset(Constants.icArrowUpPath);
  }
}
