import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';

class InvoiceDetailIssueDate extends StatelessWidget {
  final String issueDate;
  const InvoiceDetailIssueDate({
    super.key,
    required this.issueDate,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          size: Tokens.spacing.s16,
          Icons.calendar_today_outlined,
          color: Tokens.colors.lightBackground.s50,
        ),
        SizedBox(
          width: Tokens.spacing.s4,
        ),
        Text(
          issueDate,
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.lightBackground.s50,
          ),
        ),
      ],
    );
  }
}
