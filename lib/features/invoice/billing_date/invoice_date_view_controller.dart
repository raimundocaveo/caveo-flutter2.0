import 'package:flutter/material.dart';

import '../../../shared/models/fatura_model.dart';
import '../../../shared/screens/forms/fatura/fatura_observacoes_form.dart';
import 'invoice_date_view.dart';

abstract class InvoiceDateProtocol extends InvoiceDateViewModelProtocol {
  void Function(Fatura invoice)? onTapNextStep;
  void Function(String date)? oTapEditView;
  Future<DateTime> Function()? showDatePicker;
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

    widget.viewModel.showDatePicker = () async {
      final date = await showDatePicker(
        locale: const Locale('pt'),
        context: context,
        firstDate: DateTime.now(),
        initialDate: DateTime.now(),
        lastDate: DateTime.now().add(const Duration(days: 2555)),
      );

      return date ?? DateTime.now();
    };

    widget.viewModel.onTapNextStep = (invoice) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FaturaObservacoesForm(fatura: invoice),
        ),
      );
    };
  }
}
