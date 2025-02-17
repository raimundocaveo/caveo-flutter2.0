import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../models/invoice.dart';
import '../../../shared/utils/launch_url.dart';
import '../../../support/enums/invoice_status.dart';
import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/general_extensions.dart';
import '../../../support/remote_config/remote_config_provider.dart';
import '../../../support/remote_config/remote_config_values.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../digital_certificate/models/digital_certificate_models.dart';
import '../../digital_certificate/use_cases/validate_digital_certificate_use_case.dart';
import '../../profile/uses_cases/profile_use_case.dart';
import '../components/invoice_expanded_item/invoice_expanded_item_view.dart';
import '../components/invoice_expanded_item/invoice_expanded_item_view_model.dart';
import '../components/invoice_status_item/invoice_status_item_view.dart';
import '../components/invoice_status_item/invoice_status_item_view_model.dart';
import '../models/expanded_item.dart';
import '../use_cases/create_invoice_use_case.dart';
import '../use_cases/delete_invoice_use_case.dart';
import '../use_cases/get_invoices_use_case.dart';
import '../use_cases/get_provisioned_invoice_use_case.dart';
import '../use_cases/post_resendemail_use_case.dart';
import 'invoice_details_view_controller.dart';

class InvoiceDetailsViewModel extends InvoiceDetailsProtocol {
  double _opacity = 1.0;
  bool _isLoadingButton = false;
  bool _isDuplicate = false;
  String _totalProvisionedTribute = 'R\$ 0,00';

  final Invoice invoice;
  final Localization l10n;
  final ScrollController _scrollController;
  final RemoteConfigProviderProtocol remoteConfig;
  final CreateInvoiceUseCaseProtocol createInvoiceUseCase;
  final DeleteInvoiceUseCaseProtocol deleteInvoiceUseCase;
  final ProfileUseCaseProtocol profileUseCase;
  final ValidateDigitalCertificateUseCase validateDigitalCertificateUseCase;
  final GetInvoicesUseCaseProtocol invoicesUseCase;
  final GetProvisionedInvoiceTributesUseCaseProtocol
      getProvisionedInvoiceTributesUseCase;
  final ResendEmailUseCaseProtocol resendEmailUseCase;

  InvoiceDetailsViewModel({
    required scrollController,
    required this.l10n,
    required this.invoice,
    required this.remoteConfig,
    required this.deleteInvoiceUseCase,
    required this.createInvoiceUseCase,
    required this.profileUseCase,
    required this.validateDigitalCertificateUseCase,
    required this.invoicesUseCase,
    required this.getProvisionedInvoiceTributesUseCase,
    required this.resendEmailUseCase,
  }) : _scrollController = scrollController;

  @override
  String get clientName => invoice.client?.name ?? '';

  @override
  double get opacity => _opacity;

  @override
  bool get isDuplicate => _isDuplicate;

  @override
  ScrollController get scrollController => _scrollController;

  @override
  String get invoiceDescription => invoice.observation ?? '';

  @override
  bool get isLoadingButton => _isLoadingButton;

  @override
  bool get isBillingStatus => invoice.status == InvoiceStatus.billed;

  @override
  bool get isSolicitationStatus =>
      invoice.status == InvoiceStatus.billingRequested;

  @override
  bool get isNotBillingStatus => invoice.status == InvoiceStatus.notBilled;

  @override
  String get totalProvisionedTribute => _totalProvisionedTribute;

  @override
  bool get isFirstInvoice {
    return false;
  }

  @override
  bool get cancelInvoiceVisible {
    final firebaseRemoteConfig =
        remoteConfig.getBoolean(RemoteConfigValues.cancelInvoice.valueKey);

    final invoiceIssueDate = invoice.issueDate?.toDate();

    final now = DateTime.now();

    final isInvoiceFromCurrentMonth = invoiceIssueDate?.month == now.month &&
        invoiceIssueDate?.year == now.year;

    if (invoiceIssueDate.isNull() || !isInvoiceFromCurrentMonth) {
      return false;
    }

    return firebaseRemoteConfig;
  }

  @override
  bool get isExpired {
    try {
      final processedDate = invoice.processedAt;
      if (processedDate == null) return true;

      final date = DateTime.parse(processedDate);
      final now = DateTime.now();

      return date.month != now.month || date.year != now.year;
    } on FormatException catch (e) {
      debugPrint('Error converting date: $e');
      return true;
    }
  }

  @override
  String get billingDate {
    final billingDate = invoice.expectedDate ?? '';

    return billingDate
            .toDate()
            ?.toFormattedString(DateFormatType.shortDisplay) ??
        '';
  }

  @override
  String get invoiceAmount {
    final amount = invoice.amount ?? 0.0;

    return amount.toMoney();
  }

  @override
  String get issueDate {
    final issueData = invoice.issueDate ?? '';

    return issueData.toDate()?.toFormattedString(DateFormatType.shortDisplay) ??
        '';
  }

  @override
  String get submitInvoice {
    final issueDate = invoice.issueDate
            ?.toDate()
            ?.toFormattedString(DateFormatType.shortDisplay) ??
        '';
    final billingDate = invoice.expectedDate
            ?.toDate()
            ?.toFormattedString(DateFormatType.shortDisplay) ??
        '';

    if (issueDate == billingDate) return l10n.invoiceDetailsBillInputTitle;

    return l10n.invoiceDetailsScheduleInputTitle;
  }

  @override
  bool get hasService {
    final services = invoice.services ?? [];
    return services.isNotEmpty;
  }

  @override
  InvoiceExpandedItemViewModelProtocol get financeContactsViewModel {
    return InvoiceExpandedItemViewModel(
      items: _financialEmail,
      iconPathItem: Constants.icPersonPath,
      titleItem: l10n.invoiceDetailsFinancialInfoLabel,
    );
  }

  @override
  InvoiceExpandedItemViewModelProtocol get selectedServicesViewModel {
    return InvoiceExpandedItemViewModel(
      items: _selectedServices,
      iconPathItem: Constants.icPaymentPath,
      titleItem: l10n.invoiceDetailsSelectedServicesLabel,
    );
  }

  @override
  InvoiceStatusItemViewModelProtocol get invoiceStatusViewModel {
    return InvoiceStatusItemViewModel(invoice: invoice);
  }

  @override
  void didTapCreateInvoice() {
    EventTrigger.triggerEvent(event: Event.tentou_solicitar_nota_fiscal);

    onTapCreateInvoice?.call();
  }

  @override
  void didTapCancelInvoice() {
    if (isExpired && isBillingStatus) {
      showModalExpiredInvoice?.call();
    } else {
      onTapCancelInvoice?.call();
    }
    EventTrigger.triggerEvent(event: Event.tentou_cancelar_nota_fiscal);
  }

  @override
  void didTapPdfFile() {
    final pdfFile = invoice.pdfFile;
    if (pdfFile == null || pdfFile.isEmpty) {
      onFailureDownloadDocument?.call();
      return;
    }
    _downloadFile(pdfFile);
  }

  @override
  void didTapResendInvoice() {
    resendEmail();
  }

  @override
  void resendEmail() {
    final pdfFile = invoice.pdfFile;
    final xmlFile = invoice.xmlFile;

    final isEmptyPDFFile = pdfFile == null || pdfFile.isEmpty;
    final isEmptyXMLFile = xmlFile == null || xmlFile.isEmpty;

    final hasntFiles = isEmptyPDFFile || isEmptyXMLFile;

    if (hasntFiles) {
      onFailureDownloadDocument?.call();
      return;
    }

    final id = invoice.id;
    final invalidId = id == null || id <= 0;

    if (invalidId) {
      onFailureResendEmail?.call('Invalid invoice ID');
      return;
    }

    resendEmailUseCase.execute(
      id: id,
      success: () {
        onSuccessResendEmail?.call();
      },
      failure: (error) {
        onFailureResendEmail?.call(error.description);
      },
    );
  }

  @override
  void didTapXmlFile() {
    final xmlFile = invoice.xmlFile;
    if (xmlFile == null || xmlFile.isEmpty) {
      onFailureDownloadDocument?.call();
      return;
    }
    _downloadFile(xmlFile);
  }

  @override
  void didTapDuplicateInvoice() {
    profileUseCase.execute(
      success: (profile) {
        final digitalCertificateDeadline =
            profile.enterprises?.first.digitalCertificateDeadline;
        final digitalCertificateStatus = validateDigitalCertificateUseCase
            .getDigitalCertificateStatus(digitalCertificateDeadline);

        if (digitalCertificateStatus == DigitalCertificateStatus.expired) {
          return onDigitalCertificateExpired?.call();
        }

        duplicateInvoice();
      },
      failure: (error) {
        onFailureCreateInvoice?.call(error.description);
      },
    );
  }

  void duplicateInvoice() {
    _isDuplicate = !_isDuplicate;
    invoice.services = [];
    invoice.expectedDate = DateTime.now().toIso8601String();
    invoice.issueDate = DateTime.now().toIso8601String();
    notifyListeners();
  }

  @override
  Future<void> createInvoice() async {
    _changeLoadingButton(true);
    createInvoiceUseCase.execute(
      invoice: invoice,
      success: (invoice) {
        _changeLoadingButton(false);

        EventTrigger.triggerEvent(event: Event.solicitou_nota_fiscal);

        getProvisionedInvoiceTribute();
      },
      failure: (error) {
        onFailureCreateInvoice?.call(error.description);
      },
    );
  }

  @override
  void deleteInvoice() {
    deleteInvoiceUseCase.execute(
      id: invoice.id ?? -1,
      success: () {
        onSuccessCancelInvoice?.call();
        EventTrigger.triggerEvent(
            event: Event.cancelou_solicitacao_nota_fiscal);
      },
      failure: (error) {
        onFailureCancelInvoice?.call(error.description);
      },
    );
  }

  @override
  void addScrollListener() {
    _scrollController.addListener(_onScroll);
  }

  @override
  void disposeListener() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
  }

  @override
  void didTapAmount() {
    onTapAmount?.call(invoice);
  }

  @override
  void didTapClient() {
    onTapClient?.call(invoice);
  }

  @override
  void didTapDescription() {
    onTapDescription?.call(invoice);
  }

  @override
  void didTapBillingDate() {
    onTapBillingDate?.call(invoice);
  }

  @override
  void getProvisionedInvoiceTribute() {
    getProvisionedInvoiceTributesUseCase.execute(
      success: (tribute) {
        final tributeValue = tribute.total;

        // we add 15% of the original value so in case of a higher value we can cover it
        final totalTribute = tributeValue + tributeValue * 0.15;

        _totalProvisionedTribute = totalTribute.toMoney();

        notifyListeners();

        onSuccessCreateInvoice?.call();

        final isDigitalCertificateFeatureEnabled =
            getProvisionedInvoiceTributesUseCase.enabled();

        if (!isDigitalCertificateFeatureEnabled) {
          return;
        }

        showModalTributeAlert?.call();
      },
      failure: (error) {
        onFailureLoadProvisionedInvoiceTribute?.call(error.description);
      },
    );
  }

  @override
  void onRefresh() {
    notifyListeners();
  }

  void _onScroll() {
    _opacity = 1.0 - _scrollController.offset / 25;
    _opacity = _opacity.clamp(0.0, 1.0);
    notifyListeners();
  }

  List<ExpandedItem> get _selectedServices {
    final services = invoice.services ?? [];

    return services.map((service) {
      final serviceDate = service.data ?? '';

      return ExpandedItem(
        title: service.observacoes ?? '',
        subtitle: serviceDate
                .toDate()
                ?.toFormattedString(DateFormatType.shortDisplay) ??
            '',
      );
    }).toList();
  }

  List<ExpandedItem> get _financialEmail {
    final email = invoice.client?.financialEmail;

    return [ExpandedItem(title: email ?? '')];
  }

  void _changeLoadingButton(bool isLoading) {
    _isLoadingButton = isLoading;
    notifyListeners();
  }

  Future<void> _downloadFile(String url) async {
    await LaunchUrl.launchInBrowser(url);
  }
}
