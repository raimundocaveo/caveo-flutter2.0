import '../../../shared/models/myself_model.dart';
import '../../menu/use_cases/stop_billing_use_case.dart';
import '../../profile/uses_cases/profile_use_case.dart';
import '../components/invoice_item_view_model.dart';
import '../models/monthly_invoice.dart';
import '../use_cases/get_invoices_by_month_use_case.dart';
import 'invoice_list_view_controller.dart';

class InvoiceListViewModel extends InvoiceListProtocol {
  bool _isLoading = true;
  int _changeActivation = 0;
  bool _isButtonLoading = false;
  Myself? _profile;
  List<MonthlyInvoice>? _monthlyInvoices;

  final ProfileUseCaseProtocol profileUserCase;
  final StopBillingUseCaseProtocol stopBillingUseCase;
  final GetInvoicesByMonthUseCaseProtocol invoiceByMonthUseCase;

  InvoiceListViewModel({
    required this.stopBillingUseCase,
    required this.invoiceByMonthUseCase,
    required this.profileUserCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isButtonLoading => _isButtonLoading;

  @override
  List<InvoiceItemViewModel> get invoiceViewModels {
    final viewModels = _monthlyInvoices?.map((invoice) {
      return InvoiceItemViewModel(monthlyInvoices: invoice);
    }).toList();

    return viewModels ?? [];
  }

  @override
  void getInvoices() {
    _setIsLoading(isLoading: true);
    invoiceByMonthUseCase.execute(
      success: (invoices) {
        _setIsLoading(isLoading: false);
        _monthlyInvoices = invoices;
      },
      failure: (error) {
        _setIsLoading(isLoading: false);
        onFailureGetMonthlyInvoices?.call(error.description);
      },
    );
  }

  @override
  void didTapInvoiceItem(Map<String, dynamic> args) {
    onTapInvoiceItem?.call(args);
  }

  @override
  void didTapRegisterInvoice() {
    _getProfile();
  }

  @override
  void didTapActivation() {
    if (_changeActivation <= 0) {
      _changeActivation = 1;

      stopBillingUseCase.execute(
        id: _profile?.enterprises?.first.id ?? '',
        success: () {
          onTapPreviousStep?.call();
        },
        failure: (error) {
          onFailure?.call(error.description);
          _changeActivation = 0;
        },
      );
    }
  }

  void _setIsLoading({required bool isLoading}) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _setIsButtonLoading({required bool isLoading}) {
    _isButtonLoading = isLoading;
    notifyListeners();
  }

  bool get _isItBilling => _profile?.enterprises?.first.isProducing ?? true;

  void _getProfile() {
    _setIsButtonLoading(isLoading: true);
    profileUserCase.execute(
      success: (profile) {
        _setIsButtonLoading(isLoading: false);
        _profile = profile;
        _verifyBilling();
      },
      failure: (error) {
        _setIsButtonLoading(isLoading: false);
        onFailure?.call(error.description);
      },
    );
  }

  void _verifyBilling() {
    if (_isItBilling) {
      onTapRegisterInvoice?.call();
    } else {
      showActivationModal?.call();
    }
  }
}
