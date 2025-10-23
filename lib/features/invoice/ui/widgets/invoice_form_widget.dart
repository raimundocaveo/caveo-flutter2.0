import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/gradient_background/header_backgroud.dart';
import '../../../../design-system/ui/gradient_background/header_title.dart';
import '../../../../support/extensions/date_time_formatter.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../support/utils/accounting_app_routes.dart';
import '../viewmodel/invoice_form_viewmodel.dart';
import '../viewmodel/invoice_viewmodel.dart';
import 'create/invoice_review_screen.dart';

class InvoiceFormWidget extends StatefulWidget {
  final String title;
  final String description;
  final Widget actions;

  const InvoiceFormWidget({
    super.key,
    required this.title,
    required this.description,
    required this.actions,
  });

  @override
  State<InvoiceFormWidget> createState() => _InvoiceFormWidgetState();
}

class _InvoiceFormWidgetState extends State<InvoiceFormWidget> {
  @override
  Widget build(BuildContext context) {
    final invoiceFormViewModel = context.watch<InvoiceFormViewModel>();
    final invoiceViewModel = context.watch<InvoiceViewModel>();

    final headerTitle = HeaderTitle(
      title: widget.title,
      titleColor: Tokens.colors.neutralLight.s500);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderBackground(
              title: headerTitle,
              description: widget.description,
              descriptionColor: Tokens.colors.neutralLight.s600,
              backgroundColor: Tokens.colors.darkBackground.s500,
            ),
            SizedBox(height: Tokens.spacing.s20),
            Flex(
              direction: Axis.vertical,
              children: [
                InvoiceReviewItemWidget(
                  icon: Icons.medical_services_outlined,
                  title: 'Cliente',
                  description: invoiceFormViewModel.invoice.payer.name,
                  onTapChange: () {
                    invoiceFormViewModel.formMode = FormMode.edit;
                    Navigator.of(context).push(
                      context.createPageUpTransitionByName(
                        AccountingAppRoutes.payer,
                      ),
                    );
                  },
                ),
                Divider(
                  color: Tokens.colors.lightBackground.s500,
                  height: 1,
                  thickness: 1,
                ),
                if (invoiceViewModel.canChangeServiceCity) ...[
                  InvoiceReviewItemWidget(
                    icon: Icons.map_outlined,
                    title: 'Local de prestação de serviço',
                    description:
                        invoiceFormViewModel.invoice.serviceCity.display,
                    onTapChange: () {
                      invoiceFormViewModel.formMode = FormMode.edit;
                      Navigator.of(context).push(
                        context.createPageUpTransitionByName(
                          AccountingAppRoutes.serviceProvisionCity,
                        ),
                      );
                    },
                  ),
                  Divider(
                    color: Tokens.colors.lightBackground.s500,
                    height: 1,
                    thickness: 1,
                  ),
                ],
                InvoiceReviewItemWidget(
                  icon: Icons.attach_money_outlined,
                  title: 'Valor',
                  description:
                      invoiceFormViewModel.invoice.amount.value.toMoney(),
                  onTapChange: () {
                    invoiceFormViewModel.formMode = FormMode.edit;
                    Navigator.of(context).push(
                      context.createPageUpTransitionByName(
                        AccountingAppRoutes.invoiceValue,
                      ),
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
                  description: invoiceFormViewModel.invoice.expectedDate.value
                      .toFormattedString(DateFormatType.shortDisplay),
                  onTapChange: () {
                    invoiceFormViewModel.formMode = FormMode.edit;
                    Navigator.of(context).push(
                      context.createPageUpTransitionByName(
                        AccountingAppRoutes.invoiceIssueDate,
                      ),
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
                  title: 'Previsão de recebimento',
                  description: invoiceFormViewModel.invoice.previewReceivedAt
                          ?.toFormattedString(
                        DateFormatType.shortDisplay,
                      ) ??
                      'Não informada',
                  onTapChange: () {
                    invoiceFormViewModel.formMode = FormMode.edit;
                    Navigator.of(context).push(
                      context.createPageUpTransitionByName(
                        AccountingAppRoutes.invoicePreviewReceive,
                      ),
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
                  description:
                      invoiceFormViewModel.invoice.description.description,
                  onTapChange: () {
                    invoiceFormViewModel.formMode = FormMode.edit;
                    Navigator.of(context).push(
                      context.createPageUpTransitionByName(
                        AccountingAppRoutes.invoiceDescription,
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Tokens.colors.neutralLight.s50,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(Tokens.spacing.s16),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 15,
            ),
          ],
        ),
        padding: EdgeInsets.only(
          top: Tokens.spacing.s16,
        ),
        child: widget.actions,
      ),
    );
  }
}
