import 'package:flutter/material.dart';

import '../../design-system/tokens.dart';
import '../../shared/components/card_button.dart';
import '../utils/constants.dart';
import '../utils/svg_viewer.dart';

class RecentItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const RecentItem({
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
      trailing: Icon(
        Icons.chevron_right,
        color: Tokens.colors.neutralDark.s300,
      ),
      icon: SvgViewer(
        assetPath: Constants.icRecentClock,
        color: Tokens.colors.brand.s700,
      ),
    );
  }
}
