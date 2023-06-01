import 'package:flutter/widgets.dart';

import '../../../shared/models/fatura_model.dart';
import '../billing_date/invoice_date_view_controller.dart';
import '../models/args_invoice_date.dart';
import 'invoice_amount_view.dart';

abstract class InvoiceAmountProtocol extends InvoiceAmountViewModelProtocol {
  void Function(Fatura invoice)? onTapNextStep;

  void amountCalculate();
}

class InvoiceAmountViewController extends StatefulWidget {
  final InvoiceAmountProtocol viewModel;

  const InvoiceAmountViewController({super.key, required this.viewModel});

  @override
  State<InvoiceAmountViewController> createState() => _InvoiceAmountViewControllerState();
}

class _InvoiceAmountViewControllerState extends State<InvoiceAmountViewController> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.amountCalculate();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return InvoiceAmountView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapNextStep = (invoice) {
      final arguments = ArgumentsInvoiceDate(invoice: invoice, isEditable: false);

      Navigator.pushNamed(context, InvoiceDateViewController.route, arguments: arguments);
    };
  }
}
