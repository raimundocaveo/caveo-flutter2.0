import 'package:flutter/widgets.dart';
import '../../../models/editable_form_arguments.dart';
import '../../../models/invoice.dart';
import '../../../shared/models/myself_model.dart';
import '../billing_date/invoice_date_view_controller.dart';
import 'invoice_amount_view.dart';

abstract class InvoiceAmountProtocol extends InvoiceAmountViewModelProtocol {
  void Function(Invoice invoice)? onTapNextStep;
  void Function(Invoice invoice)? onPopWithResult;

  void calculateAmount();
  Future<Myself> getUserProfile();
}

class InvoiceAmountViewController extends StatefulWidget {
  final InvoiceAmountProtocol viewModel;

  const InvoiceAmountViewController({super.key, required this.viewModel});

  @override
  State<InvoiceAmountViewController> createState() =>
      _InvoiceAmountViewControllerState();
}

class _InvoiceAmountViewControllerState
    extends State<InvoiceAmountViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.calculateAmount();
    widget.viewModel.getUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    return InvoiceAmountView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onPopWithResult = (invoice) {
      Navigator.pop(context, invoice);
    };

    widget.viewModel.onPopWithResult = (invoice) {
      Navigator.pop(context, invoice);
    };

    widget.viewModel.onTapNextStep = (invoice) {
      final arguments =
          EditableFormArgument<Invoice>(value: invoice, isEditable: false);

      Navigator.pushNamed(context, InvoiceDateViewController.route,
          arguments: arguments);
    };
  }
}
