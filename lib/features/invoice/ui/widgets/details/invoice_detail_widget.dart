import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import '../../viewmodel/invoice_detail_viewmodel.dart';
import 'invoice_detail_business_payer.dart';
import 'invoice_detail_issue_data.dart';

class InvoiceDetailWidget extends StatelessWidget {
  const InvoiceDetailWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<InvoiceDetailViewModel>();
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InvoiceDetailIssueDate(
              issueDate:
                  viewModel.invoice?.formatedExpectedDate() ?? 'Não faturada',
            ),
            SizedBox(width: Tokens.spacing.s8),
            Text(
              '•',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.lightBackground.s50,
              ),
            ),
            SizedBox(width: Tokens.spacing.s8),
            Expanded(
              child: InvoiceDetailBusinessPayer(
                businessName: viewModel.invoice?.serviceRecipient.name ?? '-',
              ),
            ),
          ],
        ));
  }
}
