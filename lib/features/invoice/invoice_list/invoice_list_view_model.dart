import '../../../models/date_range.dart';
import '../../../models/invoice.dart';
import '../../../shared/models/myself_model.dart';
import '../../../shared/utils/date_format_utils.dart';
import '../../../support/remote_config/remote_config_provider.dart';
import '../../../support/remote_config/remote_config_values.dart';
import '../../digital_certificate/models/digital_certificate_models.dart';
import '../../digital_certificate/use_cases/validate_digital_certificate_use_case.dart';
import '../../menu/use_cases/stop_billing_use_case.dart';
import '../../profile/uses_cases/profile_use_case.dart';
import '../components/invoice_item_view_model.dart';
import '../models/monthly_invoice.dart';
import '../use_cases/get_invoices_by_month_use_case.dart';
import '../use_cases/get_recent_invoices_use_case.dart';
import 'invoice_list_view_controller.dart';

class InvoiceListViewModel extends InvoiceListProtocol {
  bool _isLoading = true;
  bool _isButtonLoading = false;
  bool _didYouStopBilling = true;
  Myself? _profile;
  List<MonthlyInvoice>? _monthlyInvoices;
  Invoice? _mostRecentInvoice;

  final ProfileUseCaseProtocol profileUserCase;
  final StopBillingUseCaseProtocol stopBillingUseCase;
  final GetInvoicesByMonthUseCaseProtocol invoiceByMonthUseCase;
  final GetRecentInvoicesUseCaseProtocol getRecentInvoicesUseCase;
  final ValidateDigitalCertificateUseCase validateDigitalCertificateUseCase;
  final RemoteConfigProviderProtocol remoteConfig;

  InvoiceListViewModel({
    required this.stopBillingUseCase,
    required this.invoiceByMonthUseCase,
    required this.profileUserCase,
    required this.getRecentInvoicesUseCase,
    required this.validateDigitalCertificateUseCase,
    required this.remoteConfig,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isButtonLoading => _isButtonLoading;

  @override
  List<InvoiceItemViewModel> get invoiceViewModels {
    final viewModels = _monthlyInvoices?.map((invoice) {
      return InvoiceItemViewModel(
        monthlyInvoices: invoice,
        onTapInvoiceItem: didTapInvoiceItem,
      );
    }).toList();

    return viewModels ?? [];
  }

  @override
  String get recentInvoiceSubTitle => _mostRecentInvoice?.client?.name ?? '';

  @override
  String get recentInvoiceTitle => DateFormatUtils.yMMMMd(_mostRecentInvoice?.updatedAt ?? '') ?? '';

  bool get shouldShowDigitalCertificateAlert {
    return remoteConfig.getBoolean(RemoteConfigValues.alertDigitalCertificateDeadline.valueKey);
  }

  @override
  void getInvoices() {
    _setIsLoading(true);
    invoiceByMonthUseCase.execute(
      success: (invoices) {
        _setIsLoading(false);
        _monthlyInvoices = invoices;
      },
      failure: (error) {
        _setIsLoading(false);
        onFailureGetMonthlyInvoices?.call(error.description);
      },
    );
  }

  @override
  void getRecentInvoices() {
    _setIsLoading(true);
    getRecentInvoicesUseCase.execute(
      success: (invoices) {
        _mostRecentInvoice = invoices.first;
        _setIsLoading(false);
      },
      failure: (error) {
        _setIsLoading(false);
      },
    );
  }

  @override
  void didTapRecentInvoice() {
    final invoice = _mostRecentInvoice;
    if (invoice == null) return;
    onTapRecentInvoice?.call(invoice);
  }

  @override
  void didTapInvoiceItem(DateRange dateRange) {
    onTapInvoiceItem?.call(dateRange);
  }

  @override
  void didTapRegisterInvoice() {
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

  @override
  void didTapActivation() {
    if (_didYouStopBilling) {
      _didYouStopBilling = false;

      stopBillingUseCase.execute(
        id: _profile?.enterprises?.first.id ?? '',
        success: () {
          onTapPreviousStep?.call();
        },
        failure: (error) {
          onFailure?.call(error.description);
          _didYouStopBilling = true;
        },
      );
    }
  }

  void _setIsLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _setIsButtonLoading({required bool isLoading}) {
    _isButtonLoading = isLoading;
    notifyListeners();
  }

  void _verifyBilling() {
    final isBilling = _profile?.enterprises?.first.isProducing ?? true;   

    final digitalCertificateDeadline = _profile?.enterprises?.first.digitalCertificateDeadline;
    final digitalCertificateStatus = validateDigitalCertificateUseCase.getDigitalCertificateStatus(digitalCertificateDeadline);

    if (!isBilling) {
      return showActivationModal?.call();
    } 

    // remote config dictates if the alert should be shown
    if (shouldShowDigitalCertificateAlert && digitalCertificateStatus == DigitalCertificateStatus.expired) {
      return onDigitalCertificateExpired?.call();
    }
    
    onTapRegisterInvoice?.call();
  }
}
