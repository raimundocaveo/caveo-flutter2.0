import 'package:flutter/material.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class ListViewItem extends StatelessWidget {
  final String title;
  final String value;
  final String subTitle;
  final Color accentColor;

  const ListViewItem({
    super.key,
    required this.title,
    required this.subTitle,
    required this.value,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 4, color: accentColor),
              const SizedBox(width: 10),
              SizedBox(
                width: 230,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: ApplicationTypography.segoeSemiBold(16, ApplicationColors.greyMiddle),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(subTitle, style: ApplicationTypography.segoeRegularLightGray01(16)),
                  ],
                ),
              ),
            ],
          ),
          Text(
            value,
            style: ApplicationTypography.segoeSemiBold(16, ApplicationColors.greyMiddle),
          ),
        ],
      ),
    );
  }
}
