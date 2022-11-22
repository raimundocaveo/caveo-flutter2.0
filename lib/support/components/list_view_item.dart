import 'package:flutter/material.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class ListViewItem extends StatelessWidget {
  final String title;
  final String value;
  final String subTitle;

  const ListViewItem({super.key, required this.title, required this.subTitle, required this.value});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(width: 4, color: ApplicationColors.green),
              const SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: ApplicationTypography.segoeSemiBold(16, ApplicationColors.darkGray),
                  ),
                  Text(subTitle, style: ApplicationTypography.segoeRegularLightGray01(16)),
                ],
              ),
            ],
          ),
          Text('R\$ $value', style: ApplicationTypography.segoeSemiBold(16, ApplicationColors.darkGray)),
        ],
      ),
    );
  }
}
