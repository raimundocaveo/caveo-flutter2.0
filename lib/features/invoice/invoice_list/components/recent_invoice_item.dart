import 'package:flutter/material.dart';

import '../../../../shared/components/card_button.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';

class RecentInvoiceItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const RecentInvoiceItem({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CardButton(
      onPressed: onTap,
      labelText: title,
      subtitleText: subtitle,
      trailing: const Icon(
        Icons.chevron_right,
        color: AppColors.darkerGrey,
      ),
      icon: const SvgViewer(
        assetPath: Constants.icRecentClock,
        colorFilter: ColorFilter.mode(
          AppColors.baseBlue01,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
