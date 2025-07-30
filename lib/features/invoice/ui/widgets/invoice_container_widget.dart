import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../support/extensions/date_time_formatter.dart';

class InvoiceContainerWidget extends StatelessWidget {
  final String? issueAt;
  final String enterpriseName;
  const InvoiceContainerWidget({
    super.key,
    required this.issueAt,
    required this.enterpriseName,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(Tokens.spacing.s12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {},
        child: Container(
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(Tokens.spacing.s12),
            border: Border.all(color: Tokens.colors.neutral.s200),
          ),
          child: Padding(
            padding: EdgeInsets.all(Tokens.spacing.s12),
            child: Row(
              children: [
                const InvoiceContainerIcon(),
                SizedBox(width: Tokens.spacing.s12),
                InvoiceContainerContent(
                  issueAt: issueAt ?? 'Não faturada',
                  enterpriseName: enterpriseName,
                ),
                Icon(
                  Icons.chevron_right,
                  color: Tokens.colors.neutral.s500,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class InvoiceContainerContent extends StatelessWidget {
  final String issueAt;
  final String enterpriseName;
  const InvoiceContainerContent({
    super.key,
    required this.issueAt,
    required this.enterpriseName,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            issueAt,
            style: Tokens.typography.paragraph01Medium.copyWith(
              color: Tokens.colors.neutral.s900,
            ),
          ),
          Text(
            enterpriseName,
            style: Tokens.typography.paragraph02Medium.copyWith(
              color: Tokens.colors.digitalBlue.s800,
            ),
          ),
        ],
      ),
    );
  }
}

class InvoiceContainerIcon extends StatelessWidget {
  const InvoiceContainerIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.brandGreen.s50,
        borderRadius: BorderRadius.circular(Tokens.spacing.s4),
      ),
      padding: EdgeInsets.all(Tokens.spacing.s8),
      child: Icon(
        Icons.receipt_long,
        color: Tokens.colors.brandGreen.s500,
      ),
    );
  }
}
