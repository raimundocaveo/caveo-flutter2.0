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
      height: 50,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 2, color: accentColor),
              const SizedBox(width: 10),
              SizedBox(
                width: 230,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: ApplicationTypography.poppinsMedium(14, ApplicationColors.grey),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      subTitle,
                      style: ApplicationTypography.poppinsMedium(12, ApplicationColors.lightGrey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Text(
            value,
            style: ApplicationTypography.poppinsMedium(14, ApplicationColors.lightGrey),
          ),
        ],
      ),
    );
  }
}
