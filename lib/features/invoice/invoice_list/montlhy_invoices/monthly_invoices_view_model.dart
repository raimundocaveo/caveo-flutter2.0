import '../../../../support/extensions/string_formatter.dart';
import '../../models/monthly_invoice_range.dart';
import '../../use_cases/get_invoices_use_case.dart';
import 'monthly_invoices_view.dart';

class MonthlyInvoicesViewModel extends MonthlyInvoicesViewModelProtocol {
  final MonthlyInvoiceRange monthRange;

  final GetInvoicesUseCaseProtocol getInvoicesUseCase;

  MonthlyInvoicesViewModel({
    required this.monthRange,
    required this.getInvoicesUseCase,
  });

  @override
  String get firstDay => monthRange.firstDay;

  @override
  String get lastDay => monthRange.lastDay;

  @override
  String get month => monthRange.firstDay.monthFromDateFormatted().capitalized();

  @override
  String get year => monthRange.firstDay.yearFromDateFormatted();

  @override
  void getInvoices() {
    getInvoicesUseCase.execute(
      dateRange: monthRange,
      success: (invoices) {},
      failure: (error) {},
    );
  }

  @override
  void onChangedSearchInvoice(String search) {}
}
