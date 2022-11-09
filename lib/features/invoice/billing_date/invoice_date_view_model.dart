import '../../../shared/models/fatura_model.dart';
import '../models/args_invoice_date.dart';
import 'invoice_date_view_controller.dart';

enum DateMode { now, future }

class InvoiceDateViewModel extends InvoiceDateProtocol {
  final ArgsInvoiceDate args;
  DateTime _date = DateTime.now();
  DateMode dateMode = DateMode.now;

  InvoiceDateViewModel({required this.args});

  @override
  Fatura get invoiceResume => args.invoice;

  @override
  DateTime get date => _date;

  @override
  DateMode get radioState => dateMode;

  @override
  void changeStatus(DateMode mode) {
    dateMode = mode;
    notifyListeners();
  }

  @override
  void changeDateBilling(DateTime date) {
    _date = date;

    args.invoice.expectedDate = _date.toIso8601String();
  }

  @override
  void didTapNextStep() {
    args.invoice.expectedDate ??= _date.toIso8601String();

    if (args.isEditable) {
      onPopEditView?.call(args.invoice.expectedDate ?? '');
    } else {
      onTapNextStep?.call(args.invoice);
    }
  }

  @override
  void verifyNullDatePicker(DateTime? date) {
    if (date == null) {
      changeStatus(DateMode.now);
      changeDateBilling(DateTime.now());
    }
    changeDateBilling(date!);
  }
}
