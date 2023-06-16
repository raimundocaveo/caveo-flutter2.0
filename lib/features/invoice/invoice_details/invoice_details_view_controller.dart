import 'package:flutter/material.dart';

import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../invoice_factory.dart';
import 'invoice_details_view.dart';

abstract class InvoiceDetailsProtocol extends InvoiceDetailsViewModelProtocol {
  void Function()? onTapCreateInvoice;
  void Function()? onTapCancelInvoice;
  void Function()? onSuccessCreateInvoice;
  void Function()? onSuccessCancelInvoice;
  void Function(String error)? onFailureCreateInvoice;
  void Function(String error)? onFailureCancelInvoice;

  void createInvoice() {}
  void disposeListener();
  void addScrollListener();
}

class InvoiceDetailsViewController extends StatefulWidget {
  final InvoiceDetailsProtocol viewModel;

  const InvoiceDetailsViewController({super.key, required this.viewModel});

  @override
  State<InvoiceDetailsViewController> createState() => _InvoiceDetailsViewControllerState();
}

class _InvoiceDetailsViewControllerState extends State<InvoiceDetailsViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.addScrollListener();
  }

  @override
  void dispose() {
    widget.viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InvoiceDetailsView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onSuccessCreateInvoice = () {
      Navigator.popUntil(context, ModalRoute.withName(InvoiceFactory.invoiceListRoute));
    };

    widget.viewModel.onTapCreateInvoice = () {
      showDefaultBottomSheet(
        title: 'Confirmar faturamento',
        iconPath: Constants.imgHandDocumentPath,
        message:
            'Se você tiver alguma dúvida sobre o cancelamento de nota fiscal entre em contato com o nosso suporte.',
        onTapCancelButton: Navigator.of(context).pop,
        confirmButtonLabel: 'Confirmar',
        onTapConfirmButton: () {
          widget.viewModel.createInvoice();
          Navigator.pop(context);
        },
      );
    };
  }
}
