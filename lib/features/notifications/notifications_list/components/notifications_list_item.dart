import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';

class NotificationItem extends StatelessWidget {
  final String title;
  final DateTime createdAt;
  final String description;
  final bool isSelected;
  final bool isRead; // Add a new parameter to indicate if the notification is read
  final VoidCallback? onTap;
  final ValueChanged<bool?>? onCheckboxChanged;

  const NotificationItem({
    Key? key,
    required this.title,
    required this.createdAt,
    required this.description,
    this.isSelected = false,
    required this.isRead,
    this.onTap,
    this.onCheckboxChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(top: 18.0, bottom: 18.0, right: 18.0, left: 6.0),
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                if (onCheckboxChanged != null) {
                  onCheckboxChanged?.call(!isSelected);
                }
              },
              child: Checkbox(
                value: isSelected,
                onChanged: onCheckboxChanged,
                side: const BorderSide(color: Colors.blue),
                activeColor: Colors.blue,
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        DateFormat('dd.MM.yyyy - HH:mm').format(createdAt),
                        style: AppFonts.golosTextMedium(
                          12,
                          AppColors.notificationText,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (!isRead)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.red,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'NOVO',
                            style: AppFonts.golosTextMedium(10, AppColors.white),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: AppFonts.golosTextMedium(
                      12,
                      AppColors.notificationText,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: AppFonts.golosTextMedium(
                      12,
                      AppColors.notificationText,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 28),
            const SvgViewer(
              assetPath: Constants.icChevronRight,
              width: 12,
              color: AppColors.notificationIcon,
            ),
          ],
        ),
      ),
    );
  }
}
