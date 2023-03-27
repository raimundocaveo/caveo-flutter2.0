import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../support/extensions/double_formatter.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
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
              color: ApplicationColors.grey,
            ),
            title: Text(
              item.typeDecription(Localize.instance.l10n),
              style: ApplicationTypography.poppinsRegular(14, ApplicationColors.grey),
            ),
            trailing: Text(
              item.value.toMoney(),
              style: ApplicationTypography.poppinsRegular(14, ApplicationColors.grey),
            ),
          );
        },
      ).toList(),
    );
  }
}
