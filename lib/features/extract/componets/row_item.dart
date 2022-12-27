import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';

class RowItem extends StatelessWidget {
  final int index;
  final String date;
  final String price;
  final String title;
  final bool isExpenses;

  const RowItem({
    super.key,
    required this.index,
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
      leading: _selectIcon(index),
      title: Text(
        title,
        style: ApplicationTypography.poppinsMedium(
          14,
          ApplicationColors.darkGray,
        ),
      ),
      trailing: Text(
        price,
        style: ApplicationTypography.poppinsMedium(
          14,
          ApplicationColors.darkGray,
        ),
      ),
      subtitle: Text(
        date,
        style: ApplicationTypography.poppinsMedium(
          12,
          ApplicationColors.lightGrey,
        ),
      ),
    );
  }

  Widget _selectIcon(int index) {
    if (isExpenses) {
      return const Icon(FontAwesomeIcons.arrowDownLong, size: 25, color: ApplicationColors.lightRed);
    }
    return const Icon(FontAwesomeIcons.arrowUpLong, size: 25, color: ApplicationColors.green);
  }
}
