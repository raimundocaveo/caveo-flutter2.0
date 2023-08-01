import 'package:flutter/material.dart';

import '../../../models/invoice.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../invoice_factory.dart';
import 'invoice_date_view.dart';

abstract class InvoiceDateProtocol extends InvoiceDateViewModelProtocol {
  void Function(Invoice invoice)? onTapNextStep;
  void Function(String date)? oTapEditView;
  Future<DateTime> Function()? showCalendarBottomSheet;
}

class InvoiceDateViewController<ViewModel extends InvoiceDateProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/invoice_date';

  const InvoiceDateViewController({super.key, required this.viewModel});

  @override
  State<InvoiceDateViewController> createState() => _InvoiceDateViewControllerState();
}

class _InvoiceDateViewControllerState extends State<InvoiceDateViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return InvoiceDateView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.oTapEditView = (date) {
      Navigator.pop(context, date);
    };

    widget.viewModel.showCalendarBottomSheet = () async {
      final date = await showCalendarBottomSheet(
        firstDay: DateTime.now(),
        lastDay: DateTime.now().add(const Duration(days: 2555)),
      );

      return date ?? DateTime.now();
    };

    widget.viewModel.onTapNextStep = (invoice) {
      Navigator.pushNamed(context, InvoiceFactory.invoiceDescriptionRoute, arguments: invoice);
    };
  }
}
