import 'package:flutter/material.dart';

import '../../../../../../design-system/tokens.dart';

class PersonalDataItemWidget extends StatelessWidget {
  final String subtitle;
  final String data;

  const PersonalDataItemWidget({
    super.key,
    required this.subtitle,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                subtitle,
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutral.s500,
                ),
              ),
              SizedBox(
                height: Tokens.spacing.s4,
              ),
              Text(
                data,
                style: Tokens.typography.paragraph01Medium.copyWith(
                  color: Tokens.colors.neutral.s900,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
