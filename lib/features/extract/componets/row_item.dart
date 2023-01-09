import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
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
        style: ApplicationTypography.poppinsMedium(
          14,
          ApplicationColors.darkGrey,
        ),
      ),
      trailing: Text(
        price,
        style: ApplicationTypography.poppinsMedium(
          14,
          ApplicationColors.darkGrey,
        ),
      ),
      subtitle: Text(
        date,
        style: ApplicationTypography.poppinsMedium(
          12,
          ApplicationColors.lightGrey02,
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
