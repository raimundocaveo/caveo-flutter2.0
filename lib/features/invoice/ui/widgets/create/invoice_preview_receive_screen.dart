import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../support/components/default_new_scaffold.dart';
import '../../../../../support/utils/accounting_app_routes.dart';

import '../../viewmodel/invoice_form_viewmodel.dart';

class InvoicePreviewReceiveScreen extends StatefulWidget {
  const InvoicePreviewReceiveScreen({super.key});

  @override
  State<InvoicePreviewReceiveScreen> createState() =>
      _InvoicePreviewReceiveScreenState();
}

class _InvoicePreviewReceiveScreenState
    extends State<InvoicePreviewReceiveScreen> {
  @override
  Widget build(BuildContext context) {
    final invoiceViewModel = context.watch<InvoiceFormViewModel>();
    return DefaultNewScaffold(
      iconGoBack: invoiceViewModel.formMode == FormMode.edit
          ? Icons.close
          : Icons.arrow_back,
      title: 'Emitir nota fiscal',
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(Tokens.spacing.s20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Informe a data prevista para você receber o pagamento dessa nota',
                style: Tokens.typography.heading02Medium.copyWith(
                  color: Tokens.colors.neutralDark.s700,
                ),
              ),
              CalendarDatePicker(
                initialDate:
                    invoiceViewModel.handleInitialDate(invoiceViewModel),
                firstDate: DateTime.now(),
                currentDate: invoiceViewModel.invoice.previewReceivedAt,
                lastDate: DateTime.now().add(const Duration(days: 365)),
                onDateChanged: (date) {
                  try {
                    invoiceViewModel.updateReceivedPreviewDate(date);
                  } on ArgumentError {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Data inválida. Por favor, escolha uma data válida.',
                        ),
                      ),
                    );
                  } on Object {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Erro ao atualizar a data de emissão.',
                        ),
                      ),
                    );
                  }
                },
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: EdgeInsets.only(bottom: Tokens.spacing.s48),
        child: Padding(
          padding: EdgeInsets.only(
            left: Tokens.spacing.s20,
            right: Tokens.spacing.s20,
          ),
          child: ButtonWidget(
            onPressed: () {
              final vm =
                  Provider.of<InvoiceFormViewModel>(context, listen: false);

              if (vm.formMode == FormMode.duplicate) {
                Navigator.of(context)
                    .pushNamed(AccountingAppRoutes.invoiceDuplicateReview);
                return;
              }

              if (vm.formMode == FormMode.edit) {
                Navigator.of(context).pop();
                return;
              }

              if (vm.formMode == FormMode.create) {
                Navigator.of(context)
                    .pushNamed(AccountingAppRoutes.invoiceReview);
              } else {
                Navigator.of(context)
                    .pushNamed(AccountingAppRoutes.invoiceEditReview);
              }
            },
            text: 'Salvar',
          ),
        ),
      ),
    );
  }
}
