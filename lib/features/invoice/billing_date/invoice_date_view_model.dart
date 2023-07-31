import 'package:table_calendar/table_calendar.dart';

import '../../../models/editable_form_arguments.dart';
import '../../../models/invoice.dart';
import '../../../support/extensions/double_formatter.dart';
import 'invoice_date_view_controller.dart';

enum DateMode { now, future }

class InvoiceDateViewModel extends InvoiceDateProtocol {
  DateTime _currentDate = DateTime.now();
  DateMode _dateMode = DateMode.now;

  final EditableFormArgument<Invoice> argumentsInvoiceDate;

  InvoiceDateViewModel({required this.argumentsInvoiceDate});

  @override
  DateMode get radioState => _dateMode;

  @override
  String get clientName => argumentsInvoiceDate.value.client?.name ?? '';

  @override
  String get invoiceAmount {
    final amount = argumentsInvoiceDate.value.amount ?? 0.0;

    return amount.toMoney();
  }

  @override
  void didTapNextStep() {
    argumentsInvoiceDate.value.expectedDate = _currentDate.toIso8601String();

    if (argumentsInvoiceDate.isEditable) {
      oTapEditView?.call(argumentsInvoiceDate.value.expectedDate ?? '');
    } else {
      onTapNextStep?.call(argumentsInvoiceDate.value);
    }
  }

  @override
  void didTapBillingNow(DateMode? dateMode) {
    _currentDate = DateTime.now();
    _dateMode = dateMode ?? DateMode.now;

    notifyListeners();
  }

  @override
  Future<void> didTapChooseDate(DateMode? dateMode) async {
    final date = await showCalendarBottomSheet?.call();

    if (isSameDay(date, DateTime.now()) || date == null) {
      didTapBillingNow(DateMode.now);
      return;
    }
    _currentDate = date;
    _dateMode = dateMode ?? DateMode.future;

    notifyListeners();
  }
}
