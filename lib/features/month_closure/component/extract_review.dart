import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../support/extensions/double_formatter.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/localize.dart';
import '../models/expansion_item.dart';

class ExtractReview extends StatelessWidget {
  final List<ExpansionItem> items;

  const ExtractReview({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items.map(
        (item) {
          return ListTile(
            leading: SvgPicture.asset(
              item.iconPath,
              colorFilter: ColorFilter.mode(
                ApplicationColors.grey,
                BlendMode.srcIn,
              ),
            ),
            title: Text(
              item.typeDecription(Localize.instance.l10n),
              style: AppFonts.golosTextRegular(14, AppColors.grey),
            ),
            trailing: Text(
              item.value.toMoney(),
              style: AppFonts.golosTextRegular(14, AppColors.grey),
            ),
          );
        },
      ).toList(),
    );
  }
}
