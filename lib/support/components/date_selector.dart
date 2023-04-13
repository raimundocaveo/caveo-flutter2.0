import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class DateSelector extends StatelessWidget {
  final String label;
  final String dateFormat;
  final VoidCallback onTap;

  const DateSelector({super.key, required this.label, required this.dateFormat, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 30,
        margin: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Colors.grey.withOpacity(0.5),
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: ApplicationTypography.poppinsMedium(12, ApplicationColors.grey),
            ),
            Text(
              dateFormat,
              style: ApplicationTypography.poppinsMedium(12, ApplicationColors.grey),
            ),
            Icon(
              FontAwesomeIcons.calendar,
              color: ApplicationColors.lightGrey.withOpacity(0.7),
              size: 12,
            ),
          ],
        ),
      ),
    );
  }
}
