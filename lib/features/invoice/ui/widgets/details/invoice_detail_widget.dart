import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';
import 'invoice_detail_business_payer.dart';
import 'invoice_detail_issue_data.dart';

class InvoiceDetailWidget extends StatelessWidget {
  const InvoiceDetailWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const InvoiceDetailIssueDate(
            issueDate: '01/01/2023',
          ),
          SizedBox(
            width: Tokens.spacing.s8,
          ),
          SizedBox(
            width: Tokens.spacing.s8,
            child: Text(
              '•',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.lightBackground.s50,
              ),
            ),
          ),
          SizedBox(
            width: Tokens.spacing.s8,
          ),
          const Expanded(
            child: InvoiceDetailBusinessPayer(
              businessName:
                  'Hospital Sírio Libanês fjdasklfjdskfjdslkakldsjflkadsfl dksjfkj',
            ),
          ),
        ],
      ),
    );
  }
}
