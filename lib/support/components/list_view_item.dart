import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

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
                      style: AppFonts.golosTextMedium(14, AppColors.grey),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      subTitle,
                      style: AppFonts.golosTextMedium(12, AppColors.lightGrey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Text(
            value,
            style: AppFonts.golosTextMedium(14, AppColors.lightGrey),
          ),
        ],
      ),
    );
  }
}
