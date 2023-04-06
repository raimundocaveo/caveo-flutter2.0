import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class MonthSelector extends StatelessWidget {
  final String monthName;
  final VoidCallback onTap;

  const MonthSelector({super.key, required this.monthName, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.transparent,
        side: const BorderSide(color: Colors.white),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Icon(
            FontAwesomeIcons.calendar,
            color: ApplicationColors.white,
            size: 12,
          ),
          const SizedBox(width: 8),
          Text(
            monthName,
            overflow: TextOverflow.ellipsis,
            style: ApplicationTypography.poppinsMedium(10, ApplicationColors.white),
          ),
          const SizedBox(width: 8),
          Container(
            height: 18,
            width: 18,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ApplicationColors.whiteDown.withOpacity(0.3),
            ),
            child: const Icon(
              FontAwesomeIcons.angleDown,
              color: ApplicationColors.white,
              size: 12,
            ),
          ),
        ],
      ),
    );
  }
}
