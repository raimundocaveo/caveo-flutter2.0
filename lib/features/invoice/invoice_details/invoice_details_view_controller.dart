import 'package:flutter/material.dart';

import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../invoice_factory.dart';
import 'invoice_details_view.dart';

abstract class InvoiceDetailsProtocol extends InvoiceDetailsViewModelProtocol {
  void Function()? showDialog;
  void Function()? onSuccessCreateInvoice;

  void createInvoice() {}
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
  }

  @override
  Widget build(BuildContext context) {
    return InvoiceDetailsView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onSuccessCreateInvoice = () {
      Navigator.pushNamed(context, InvoiceFactory.invoiceListRoute);
    };
    widget.viewModel.showDialog = () {
      showDefaultBottomSheet(
        title: 'Confirmar faturamento',
        iconPath: Constants.imgPaymentPath,
        message:
            'Se você tiver alguma dúvida sobre o cancelamento de nota fiscal entre em contato com o nosso suporte.',
        onTapCancelButton: () {
          Navigator.pop(context);
        },
        confirmButtonLabel: 'Confirmar',
        onTapConfirmButton: () {
          widget.viewModel.createInvoice();
          Navigator.pop(context);
        },
      );
    };
  }
}
