import 'package:flutter/material.dart';

import '../../../../../../design-system/tokens.dart';
import '../../data/models/digital_certificate_model.dart';
import 'schedule_type_options.dart';

class ScheduleTypeOptionsRadioItemWidget extends StatelessWidget {
  final ScheduleTypeOptions option;
  final bool isSelected;
  final VoidCallback onTap;

  const ScheduleTypeOptionsRadioItemWidget({
    super.key,
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final containerColor =
        isSelected ? Tokens.colors.success.s50 : Colors.transparent;

    final titleColor = isSelected
        ? Tokens.colors.success.s600
        : Tokens.colors.neutralDark.s500;

    final icon = isSelected ? Icons.check_circle : Icons.radio_button_off;

    final iconColor = isSelected
        ? Tokens.colors.success.s600
        : Tokens.colors.neutralDark.s300;

    final borderColor = isSelected
        ? [
            Tokens.colors.brandGreen.s500,
            Tokens.colors.digitalBlue.s500,
          ]
        : [Tokens.colors.neutralDark.s300, Tokens.colors.neutralDark.s300];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: Tokens.spacing.s8),
        decoration: BoxDecoration(
          color: containerColor,
          borderRadius: BorderRadius.circular(Tokens.borderRadius.r8),
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(
                width: 3,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(Tokens.borderRadius.r8),
                    bottomLeft: Radius.circular(Tokens.borderRadius.r8),
                  ),
                  gradient: LinearGradient(
                    colors: borderColor,
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: Tokens.spacing.s12,
                    horizontal: Tokens.spacing.s16,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  option.type.translated,
                                  style: Tokens.typography.paragraph01Medium
                                      .copyWith(
                                    color: titleColor,
                                  ),
                                ),
                                if (option.isRecommended) ...[
                                  SizedBox(width: Tokens.spacing.s8),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: Tokens.spacing.s12,
                                      vertical: Tokens.spacing.s4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Tokens.colors.success.s700,
                                      borderRadius: BorderRadius.circular(
                                        Tokens.borderRadius.r999,
                                      ),
                                    ),
                                    child: Text(
                                      'Melhor para você',
                                      style: Tokens
                                          .typography.subheading01Regular
                                          .copyWith(
                                        color: Tokens.colors.success.s50,
                                      ),
                                    ),
                                  ),
                                ]
                              ],
                            ),
                            SizedBox(height: Tokens.spacing.s12),
                            Text(
                              option.type.description,
                              style:
                                  Tokens.typography.paragraph02Regular.copyWith(
                                color: Tokens.colors.neutralDark.s500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: Tokens.spacing.s8),
                      Icon(
                        icon,
                        color: iconColor,
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
