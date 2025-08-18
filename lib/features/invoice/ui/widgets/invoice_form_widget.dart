import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../design-system/ui/gradient_background/header_backgroud.dart';
import '../../../../support/extensions/date_time_formatter.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../support/utils/app_routes.dart';
import '../../../loading_state/ui/widgets/loading_screen.dart';
import '../viewmodel/invoice_form_viewmodel.dart';
import '../viewmodel/invoice_viewmodel.dart';
import 'create/invoice_review_screen.dart';

class InvoiceFormWidget extends StatefulWidget {
  final String title;
  final String description;
  final Widget actions;

  const InvoiceFormWidget(
      {super.key,
      required this.title,
      required this.description,
      required this.actions});

  @override
  State<InvoiceFormWidget> createState() => _InvoiceFormWidgetState();
}

class _InvoiceFormWidgetState extends State<InvoiceFormWidget> {
  @override
  Widget build(BuildContext context) {
    final invoiceViewModel = context.watch<InvoiceFormViewModel>();
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderBackground(
              titleColor: Tokens.colors.neutralLight.s500,
              title: widget.title,
              description: widget.description,
              descriptionColor: Tokens.colors.neutralLight.s600,
              backgroundColor: Tokens.colors.darkBackground.s500,
            ),
            SizedBox(height: Tokens.spacing.s20),
            Flex(
              direction: Axis.vertical,
              children: [
                InvoiceReviewItemWidget(
                  icon: Icons.local_hospital_outlined,
                  title: 'Cliente',
                  description: invoiceViewModel.invoice.payer.name,
                  onTapChange: () {
                    Navigator.of(context).pushNamed(
                      AppRoutes.businessPayer,
                      arguments: {
                        'isEditing': true,
                        'returnTo': AppRoutes.invoiceReview
                      },
                    );
                  },
                ),
                Divider(
                  color: Tokens.colors.lightBackground.s500,
                  height: 1,
                  thickness: 1,
                ),
                InvoiceReviewItemWidget(
                  icon: Icons.attach_money_outlined,
                  title: 'Valor',
                  description: invoiceViewModel.invoice.amount.value.toMoney(),
                  onTapChange: () {
                    Navigator.of(context).pushNamed(
                      AppRoutes.invoiceValue,
                      arguments: {'isEditing': true},
                    );
                  },
                ),
                Divider(
                  color: Tokens.colors.lightBackground.s500,
                  height: 1,
                  thickness: 1,
                ),
                InvoiceReviewItemWidget(
                  icon: Icons.calendar_month_outlined,
                  title: 'Data de emissão',
                  description: invoiceViewModel.invoice.expectedDate.value
                      .toFormattedString(DateFormatType.shortDisplay),
                  onTapChange: () {
                    Navigator.of(context).pushNamed(
                      AppRoutes.invoiceIssueDate,
                    );
                  },
                ),
                Divider(
                  color: Tokens.colors.lightBackground.s500,
                  height: 1,
                  thickness: 1,
                ),
                InvoiceReviewItemWidget(
                  icon: Icons.document_scanner_outlined,
                  title: 'Descrição do serviço',
                  description: invoiceViewModel.invoice.description.description,
                  onTapChange: () {
                    Navigator.of(context).pushNamed(
                      AppRoutes.invoiceDescription,
                      arguments: {
                        'isEditing': true,
                      },
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: widget.actions,
    );
  }
}
