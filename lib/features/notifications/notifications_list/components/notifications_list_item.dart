import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../design-system/tokens.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';

class NotificationItem extends StatelessWidget {
  final String title;
  final DateTime createdAt;
  final String description;
  final bool isSelected;
  final bool
      isRead; // Add a new parameter to indicate if the notification is read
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
        padding: const EdgeInsets.only(
            top: 18.0, bottom: 18.0, right: 18.0, left: 6.0),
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
                side: BorderSide(color: Tokens.colors.neutralDark.s500),
                activeColor: Tokens.colors.brand.s500,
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
                        DateFormat('dd/MM/yyyy - HH:mm').format(
                            createdAt.toUtc().add(const Duration(hours: -3))),
                        style: Tokens.typography.paragraph02Medium.copyWith(
                          color: Tokens.colors.neutralDark.s400,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (!isRead)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Tokens.colors.error.s500,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text('NOVO',
                              style:
                                  Tokens.typography.paragraph03Regular.copyWith(
                                color: Tokens.colors.neutralLight.s50,
                              )),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: Tokens.typography.paragraph01Medium.copyWith(
                      color: Tokens.colors.neutralDark.s700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.neutralDark.s500,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 28),
            SvgViewer(
              assetPath: Constants.icChevronRight,
              width: 12,
              color: Tokens.colors.neutralDark.s500,
            ),
          ],
        ),
      ),
    );
  }
}
