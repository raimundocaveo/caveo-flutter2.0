import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';
import 'package:result_dart/result_dart.dart' as result_dart;
import 'package:url_launcher/url_launcher.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../core/domain/entities/user_profile.dart';
import '../../../shared/models/empresa_model.dart';
import '../../../shared/models/myself_model.dart';
import '../../../shared/services/logger/logger.dart';
import '../../../shared/services/rum/rum_metrics_service.dart';
import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/general_extensions.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../banking/models/taxes.dart';
import '../../banking/use_cases/get_all_taxes_use_case.dart';
import '../../banking/use_cases/get_automatic_payment_status_use_case.dart';
import '../../banking/use_cases/get_bank_account_status_use_case.dart';
import '../../banking/use_cases/get_bank_account_use_case.dart';
import '../../banking/use_cases/get_montly_invoices_data_use_case.dart';
import '../../banking/use_cases/get_pix_key_use_case.dart';
import '../../banking/use_cases/get_unsigned_terms_use_case.dart';
import '../../banking/use_cases/get_user_profile_use_case.dart';
import '../../banking/use_cases/send_face_recognition_key_use_case.dart';
import '../../digital_certificate/models/digital_certificate_models.dart';
import '../../digital_certificate/use_cases/validate_digital_certificate_use_case.dart';
import '../../invoice/data/repository/current_billing_repository.dart';
import '../../notifications/use_cases/get_notifications_count_use_case.dart';
import '../../nps/model/nps_arguments.dart';
import '../../profile/uses_cases/profile_use_case.dart';
import '../../taxes/models/overdue_taxes.dart';
import '../../taxes/use_cases/get_overdue_statements_use_case.dart';
import 'domain/home_alerts.dart';
import 'domain/pending_taxes_alert.dart';
import 'home_view_controller.dart';

class HomeViewModel extends HomeProtocol {
  int _currentChart = 0;
  final ListHomeAlerts _homeAlerts = ListHomeAlerts(alerts: []);

  bool? _isVisibleMoney;
  bool? _isLoading;
  bool? _isLoadingChart;

  num _balance = 0;
  num _totalIssuedInvoices = 0;
  double _totalPendingTaxes = 0;

  num _totalNotificationsUnread = 0;

  @override
  num get totalNotificationsUnread => _totalNotificationsUnread;

  bool _userHasBankingAccount = false;

  bool _userHasActiveBankingAccount = false;

  bool _automaticPayment = false;
  List<BankingTaxes> bankingTaxes = [];
  late String _expirationInvoiceDate;

  Myself? _profile;

  final Localization l10n;
  final ProfileUseCaseProtocol profileAccountUseCase;
  final ValidateDigitalCertificateUseCase validateDigitalCertificateUseCase;
  final GetOverdueTaxesUseCase getOverdueTaxesUseCase;
  final GetBankAccountStatusUseCase getBankAccountStatusUseCase;
  final GetBankAccountUseCase getBankAccountUseCase;
  final SendFaceRecognitionKeysUseCase sendFaceRecognitionKeysUseCase;
  final GetUserProfileUseCase getProfileUseCase;
  final GetMontlyInvoicesDatayUseCase getMontlyInvoicesDatayUseCase;
  final GetPixKeyUseCase getPixKeyUseCase;
  final GetNotificationsCountUseCaseProtocol getNotificationsCountUseCase;
  final GetAllTaxesUseCase getTaxes;
  final GetAutomaticPaymentStatusUseCase getAutomaticPaymentStatusUseCase;
  final CurrentBillingRepository currentBillingRepository;
  final UserProfile userProfile;

  HomeViewModel({
    required this.l10n,
    required this.pageController,
    required this.profileAccountUseCase,
    required this.validateDigitalCertificateUseCase,
    required this.getOverdueTaxesUseCase,
    required this.getBankAccountStatusUseCase,
    required this.sendFaceRecognitionKeysUseCase,
    required this.getProfileUseCase,
    required this.getBankAccountUseCase,
    required this.getMontlyInvoicesDatayUseCase,
    required this.getPixKeyUseCase,
    required this.getNotificationsCountUseCase,
    required this.getTaxes,
    required this.getAutomaticPaymentStatusUseCase,
    required this.userProfile,
    required this.currentBillingRepository,
  });

  @override
  final PageController pageController;

  @override
  bool get hasDigitalBank => _company?.hasBank ?? false;

  @override
  String get avatarLink => _profile?.avatarUrl ?? '';

  @override
  String get crm => _profile?.crm ?? Constants.loadingWidgetKey;

  @override
  String get enterpriseId => _company?.id ?? '';

  @override
  String get username =>
      _profile?.name?.split(' ').first ?? Constants.loadingWidgetKey;

  @override
  bool get isLoading => _isLoading ?? true;

  @override
  bool get isLoadingChart => _isLoadingChart ?? true;

  @override
  int get currentChart => _currentChart;

  @override
  bool get isVisibleMoney => _isVisibleMoney ?? false;

  @override
  int? get counterTaxes => _profile?.pendingTaxes;

  @override
  String get expirationInvoiceDate => _expirationInvoiceDate;

  @override
  BusinessProfile get businessProfile =>
      _profile?.businessProfile ?? BusinessProfile.unknown;

  bool get isCompanyOpening =>
      _profile?.businessProfile == BusinessProfile.companyOpening;

  bool get isCompanyExchange =>
      _profile?.businessProfile == BusinessProfile.accountingExchange;

  bool get automaticPayment => _automaticPayment || false;

  @override
  double get cadastralStatus => _profile?.cadastralStatus ?? 0;

  @override
  VoidCallback get showDialog => onCompanyIsNotReady ?? () {};

  @override
  String get accountBalance => _balance.toDouble().toMoney();

  double get balance => _balance.toDouble();

  @override
  double get totalIssuedInvoices => _totalIssuedInvoices.toDouble();

  @override
  double get totalPendingTaxes => _totalPendingTaxes.toDouble();

  @override
  bool get userHasBankingAccount => _userHasBankingAccount;

  @override
  bool get userHasActiveBankingAccount => _userHasActiveBankingAccount;

  Timer? _pollingTimerAccountStatus;
  final int _poolingIntervalForAccountStatus =
      60; // #TODO: Get it from a websocket

  bool _hasPixKey = false;

  @override
  bool get hasPixKey => _hasPixKey;

  String _pixKey = '';

  String get pixKey => _pixKey;

  @override
  Future<void> loadInitialContent() async {
    final stopwatch = Stopwatch()..start();

    LoggerService.info(
      'Iniciando carregamento do conteúdo inicial da home',
      metadata: const LoggerMetadata(
        resource: 'HomeViewModel',
        additionalData: {'action': 'load_initial_content'},
      ),
    );

    // Track initial content loading start
    RUMMetricsService.trackFeatureUsage(
      feature: 'home_initial_load',
      action: 'started',
      additionalData: {
        'screen': 'home_screen',
        'user_id': userProfile.userId,
        'user_name': userProfile.name,
        'user_email': userProfile.email,
      },
    );

    final futures = [
      Future(() => getProfile()),
      fetchPixKey(),
      getNotificationsCount(),
      getTaxesUseCase(),
      loadContent(),
    ];

    try {
      await Future.wait(futures);

      _checkTaxesAlert(taxes: bankingTaxes);

      LoggerService.info(
        'Conteúdo inicial da home carregado com sucesso',
        metadata: LoggerMetadata(
          resource: 'HomeViewModel',
          additionalData: {'action': 'load_initial_content'},
          response: {
            'user_id': userProfile.userId,
            'user_name': userProfile.name,
            'user_email': userProfile.email,
            'user_cpf': userProfile.cpf,
            'user_crm': userProfile.crm,
            'user_avatar': userProfile.avatarUrl,
            'user_business_profile': userProfile.businessProfile.toString(),
            'user_cadastral_status': userProfile.cadastralStatus,
            'user_pending_taxes': userProfile.pendingTaxes,
            'user_has_banking_account': userHasBankingAccount,
            'user_has_active_banking_account': userHasActiveBankingAccount,
          },
        ),
      );

      // Track successful initial content loading
      RUMMetricsService.trackFeatureUsage(
        feature: 'home_initial_load',
        action: 'completed',
        additionalData: {
          'screen': 'home_screen',
          'duration_ms': stopwatch.elapsed.inMilliseconds,
          'user_id': userProfile.userId,
          'user_has_banking_account': userHasBankingAccount,
          'user_has_active_banking_account': userHasActiveBankingAccount,
          'total_notifications': _totalNotificationsUnread,
          'total_pending_taxes': _totalPendingTaxes,
          'total_issued_invoices': _totalIssuedInvoices,
        },
      );
    } on DioException catch (error, stackTrace) {
      LoggerService.error(
        'Erro inesperado ao carregar a página inicial',
        error: error,
        metadata: LoggerMetadata(
          resource: 'HomeViewModel',
          additionalData: {'action': 'load_initial_content'},
          response: {
            'error_message': error.response?.data?['message'] ??
                'Erro inesperado ao carregar a página inicial',
            'status_code': error.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      // Track initial content loading error
      RUMMetricsService.trackError(
        errorType: 'home_initial_load_error',
        errorMessage: error.response?.data?['message'] ??
            'Erro inesperado ao carregar a página inicial',
        screen: 'home_screen',
        additionalData: {
          'duration_ms': stopwatch.elapsed.inMilliseconds,
          'status_code': error.response?.statusCode,
          'user_id': userProfile.userId,
        },
      );

      showErrorMessage?.call('Erro inesperado ao carregar a página inicial');
    } finally {
      _changeChartLoading(false);
    }
  }

  @override
  Future<void> loadContent() async {
    final futures = [
      verifyIfUserHasBankingAccount(),
      startPollingForAccountStatus(),
      getAccountBalance(),
      getCurrentBilling(),
      getNotificationsCount(),
    ];

    try {
      await Future.wait(futures);

      await getAutomaticPaymentStatus();
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar o conteúdo da home',
        error: e,
        metadata: LoggerMetadata(
          resource: 'HomeViewModel',
          additionalData: {'action': 'load_content'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao carregar o conteúdo da home',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } finally {
      _changeChartLoading(false);
    }
  }

  Future<void> startPollingForAccountStatus() async {
    _pollingTimerAccountStatus = Timer.periodic(
        Duration(
          seconds: _poolingIntervalForAccountStatus,
        ), (timer) async {
      await verifyIfUserHasBankingAccount();

      notifyListeners();

      if (_userHasBankingAccount && _userHasActiveBankingAccount) {
        timer.cancel();
      }
    });
  }

  result_dart.AsyncResult<result_dart.Unit> getCurrentBilling() async {
    final enterpriseDocumentNumber =
        _profile?.enterprises?.first.documentNumber;

    if (enterpriseDocumentNumber == null || enterpriseDocumentNumber.isEmpty) {
      return result_dart.Failure(
        Exception('Número do documento da empresa é nulo ou vazio'),
      );
    }

    return currentBillingRepository
        .getCurrentBilling(documentNumber: enterpriseDocumentNumber)
        .fold(
      (data) {
        _totalIssuedInvoices = data;
        notifyListeners();
        return const result_dart.Success(result_dart.unit);
      },
      (error) => result_dart.Failure(error),
    );
  }

  @override
  Future<void> didTapDiscoverMore(String link) async {
    LoggerService.info(
      'Usuário tocou em descobrir mais',
      metadata: LoggerMetadata(
        resource: 'HomeViewModel',
        additionalData: {
          'action': 'tap_discover_more',
        },
        request: {
          'link': link,
        },
      ),
    );

    if (await canLaunchUrl(Uri.parse(link))) {
      LoggerService.debug(
        'Abrindo link externo',
        metadata: LoggerMetadata(
          resource: 'HomeViewModel',
          additionalData: {'action': 'open_external_link'},
          response: {'link': link},
        ),
      );

      await launchUrl(Uri.parse(link), mode: LaunchMode.externalApplication);
    } else {
      LoggerService.warn(
        'Não foi possível abrir o link',
        metadata: LoggerMetadata(
          resource: 'HomeViewModel',
          additionalData: {'action': 'open_external_link'},
          response: {'link': link},
        ),
      );

      showErrorMessage?.call('Não foi possível abrir o link');
    }
  }

  @override
  Future<void> refreshHome() async {
    LoggerService.info(
      'Iniciando atualização da home',
      metadata: const LoggerMetadata(
        resource: 'HomeViewModel',
        additionalData: {'action': 'refresh_home'},
      ),
    );

    _changeChartLoading(true);

    await loadInitialContent();

    _changeChartLoading(false);

    LoggerService.info(
      'Home atualizada com sucesso',
      metadata: const LoggerMetadata(
        resource: 'HomeViewModel',
        additionalData: {'action': 'refresh_home'},
      ),
    );
  }

  void getProfile() {
    LoggerService.debug(
      'Iniciando busca do perfil do usuário',
      metadata: const LoggerMetadata(
        resource: 'HomeViewModel',
        additionalData: {'action': 'get_profile'},
      ),
    );

    _changeLoading(true);

    profileAccountUseCase.execute(
      success: (profile) {
        LoggerService.info(
          'Perfil do usuário carregado com sucesso',
          metadata: LoggerMetadata(
            resource: 'HomeViewModel',
            additionalData: {'action': 'get_profile'},
            response: {
              'user_name': profile.name,
              'user_email': profile.email,
              'crm': profile.crm,
              'has_avatar': profile.avatarUrl?.isNotEmpty ?? false,
              'business_profile': profile.businessProfile.toString(),
              'cadastral_status': profile.cadastralStatus,
            },
          ),
        );

        _profile = profile;

        userProfile.fromMyself(profile);

        notifyListeners();
        _onSuccessGetProfile();
        _changeLoading(false);
        _sendHomeEvent();
      },
      failure: (error) {
        LoggerService.error(
          'Erro ao carregar perfil do usuário',
          error: error,
          metadata: const LoggerMetadata(
            resource: 'HomeViewModel',
            additionalData: {'action': 'get_profile'},
          ),
        );

        _changeLoading(false);
      },
    );
  }

  void _sendHomeEvent() {
    EventTrigger.triggerEvent(
      event: Event.inicio,
      id: _profile?.userId,
      name: _profile?.name,
      email: _profile?.email,
      company: _company?.name,
    );
  }

  Future<void> _onSuccessGetProfile() async {
    if (_verifyDocuments()) return;
    if (_verifyScheduling()) return;
    if (_verifyStatusCompany()) return;
    if (_verifySubscription()) return;

    if (_verifyScheduling()) return;
    if (verifyNextNps()) return;

    _verifyCompanyDigitalCertificate();
    verifyOverdueTaxes();
  }

  void handleOverdueTaxes(OverdueTaxes overdueTaxes) {
    final status =
        getOverdueTaxesUseCase.getOverdueTaxStatus(overdueTaxes.deadline);

    switch (status) {
      case TaxesStatus.settled:
        return;
      case TaxesStatus.expired:
        final deadlineDay =
            overdueTaxes.deadline.day.toString().padLeft(2, '0');
        final deadlineMonth =
            overdueTaxes.deadline.month.toString().padLeft(2, '0');
        final overdueDate =
            '$deadlineDay/$deadlineMonth/${overdueTaxes.deadline.year}';

        _expirationInvoiceDate = overdueDate;

        break;
      case TaxesStatus.expiring:
        onOverdueTaxesExpiring?.call();
        break;
    }
  }

  void verifyOverdueTaxes() {
    getOverdueTaxesUseCase.execute(
      success: (response) {
        final overdueTaxes = response['data'] as List<OverdueTaxes>;

        if (!getOverdueTaxesUseCase.enabled() || overdueTaxes.isEmpty) return;

        overdueTaxes.sort((a, b) => a.deadline.compareTo(b.deadline));

        handleOverdueTaxes(overdueTaxes.first);
      },
      failure: (error) {
        showErrorMessage?.call('Erro ao verificar pendências');
      },
    );
  }

  @override
  void onChartChange(int page) {
    LoggerService.debug(
      'Usuário alterou gráfico',
      metadata: LoggerMetadata(
        resource: 'HomeViewModel',
        additionalData: {'action': 'chart_change'},
        response: {'new_page': page},
      ),
    );

    _currentChart = page;
    notifyListeners();
  }

  @override
  void didTapMenu() {
    LoggerService.info(
      'Usuário tocou no menu',
      metadata: const LoggerMetadata(
        resource: 'HomeViewModel',
        additionalData: {'action': 'tap_menu'},
      ),
    );

    // Track menu tap
    RUMMetricsService.trackFeatureUsage(
      feature: 'home_menu',
      action: 'tapped',
      additionalData: {
        'screen': 'home_screen',
        'user_id': userProfile.userId,
        'user_name': userProfile.name,
      },
    );

    onTapMenu?.call();
  }

  @override
  void didTapSecretMoney() {
    final newVisibility = !isVisibleMoney;

    LoggerService.info(
      'Usuário alterou visibilidade do dinheiro',
      metadata: LoggerMetadata(
        resource: 'HomeViewModel',
        additionalData: {'action': 'toggle_money_visibility'},
        response: {'is_visible': newVisibility},
      ),
    );

    // Track money visibility toggle
    RUMMetricsService.trackFeatureUsage(
      feature: 'home_money_visibility',
      action: 'toggled',
      additionalData: {
        'screen': 'home_screen',
        'new_visibility': newVisibility,
        'previous_visibility': isVisibleMoney,
        'user_id': userProfile.userId,
      },
    );

    _isVisibleMoney = newVisibility;
    notifyListeners();
  }

  @override
  void didTapMonthClosure() {
    LoggerService.info(
      'Usuário tocou em fechamento mensal',
      metadata: const LoggerMetadata(
        resource: 'HomeViewModel',
        additionalData: {'action': 'tap_month_closure'},
      ),
    );

    _verifyHasCompany(onTapMonthClosure);
  }

  @override
  void didTapBankStatement() {
    LoggerService.info(
      'Usuário tocou em extrato bancário',
      metadata: const LoggerMetadata(
        resource: 'HomeViewModel',
        additionalData: {'action': 'tap_bank_statement'},
      ),
    );

    _verifyHasCompany(onTapBankStatement);
  }

  @override
  void didTapInvoices() {
    LoggerService.info(
      'Usuário tocou em notas fiscais',
      metadata: const LoggerMetadata(
        resource: 'HomeViewModel',
        additionalData: {'action': 'tap_invoices'},
      ),
    );

    _verifyCompanyIsReady();
  }

  @override
  void didTapTransfers() {
    LoggerService.info(
      'Usuário tocou em transferências',
      metadata: LoggerMetadata(
        resource: 'HomeViewModel',
        additionalData: {'action': 'tap_transfers'},
        response: {
          'has_active_banking_account': userHasActiveBankingAccount,
        },
      ),
    );

    _verifyHasCompany(
      () async {
        if (!userHasActiveBankingAccount) {
          return navigateToBankAccountOpening();
        }

        await verifyIfUserHasSeenActiveAccount?.call(() async {
          onTapTransfers?.call();
        }, () {
          navigateToBankingAccountOnboarding();
        });
      },
    );
  }

  void verifyCompanyDigitalCertificate() {
    _verifyCompanyDigitalCertificate();
  }

  @override
  void didTapMonthlyReport() {
    LoggerService.info(
      'Usuário tocou em relatório mensal',
      metadata: const LoggerMetadata(
        resource: 'HomeViewModel',
        additionalData: {'action': 'tap_monthly_report'},
      ),
    );

    _verifyHasCompany(onTapMonthlyReport);
  }

  @override
  void didTapServices() {
    LoggerService.info(
      'Usuário tocou em serviços',
      metadata: const LoggerMetadata(
        resource: 'HomeViewModel',
        additionalData: {'action': 'tap_services'},
      ),
    );

    _verifyHasCompany(onTapServices);
  }

  @override
  void didTapTaxes() {
    LoggerService.info(
      'Usuário tocou em impostos',
      metadata: const LoggerMetadata(
        resource: 'HomeViewModel',
        additionalData: {'action': 'tap_taxes'},
      ),
    );

    _verifyHasCompany(onTapTaxes);
  }

  @override
  void didTapNotifactions() {
    LoggerService.info(
      'Usuário tocou em notificações',
      metadata: LoggerMetadata(
        resource: 'HomeViewModel',
        additionalData: {'action': 'tap_notifications'},
        response: {'unread_count': totalNotificationsUnread},
      ),
    );

    // Track notifications tap
    RUMMetricsService.trackFeatureUsage(
      feature: 'home_notifications',
      action: 'tapped',
      additionalData: {
        'screen': 'home_screen',
        'unread_count': totalNotificationsUnread,
        'user_id': userProfile.userId,
      },
    );

    onTapNotifications?.call();
  }

  @override
  bool verifyNextNps() {
    final nps = _profile?.nps;
    final userId = _profile?.userId?.toInteger();

    if (nps == null || userId == null || nps.show == false || userId == -1) {
      return false;
    }

    final npsArguments = NpsArguments(nps: nps, userId: userId);

    showNps?.call(npsArguments);

    return true;
  }

  @override
  String issuedInvoicesLabel() => totalIssuedInvoices <= 0
      ? 'Sem notas emitidas este mês'
      : 'Notas fiscais emitidas';

  @override
  String get nextTaxDueDate {
    final date = DateTime.now();

    if (date.day <= 20) {
      return '20/${date.toFormattedString(DateFormatType.monthDisplay)}';
    }

    final nextMonth = DateTime(date.year, date.month + 1, 20);

    return '20/${nextMonth.toFormattedString(DateFormatType.monthDisplay)}';
  }

  bool hasPendingTaxes() {
    return totalPendingTaxes > 0;
  }

  @override
  String pendingTaxesLabel() {
    return hasPendingTaxes() ? 'Ver detalhes' : 'Nenhum tributo a ser pago';
  }

  //Private Methods
  bool get _hasNotCompany => _profile?.enterprises?.isEmpty ?? false;

  void _verifyHasCompany(Function()? navigation) {
    final isDocumentsCollected = _profile?.documentsCollected ?? false;

    if (_hasNotCompany && !isDocumentsCollected && isCompanyOpening) {
      showDocumentCollector?.call(_profile);
    } else if (_hasNotCompany && isCompanyOpening && isDocumentsCollected) {
      showStatusCompany?.call();
    } else if (_hasNotCompany && !isDocumentsCollected && isCompanyExchange) {
      showDocumentCollector?.call(_profile);
    } else if (_hasNotCompany) {
      onTapCompanyRegister?.call();
    } else {
      navigation?.call();
    }
  }

  Empresa? get _company {
    if (_profile?.enterprises?.isNotEmpty ?? false) {
      return _profile?.enterprises?.first;
    }
  }

  @override
  bool isNationalSimpleOptant() {
    return _company?.isNationalSimpleOptant ?? true;
  }

  Future<bool> _verifyTermsOfUse() async {
    final termsResponse =
        await GetUnsignedTermsUseCase(routes: BankingRoutes()).execute();

    if (termsResponse.isEmpty) {
      return false;
    }

    final hasTerms = termsResponse.isNotEmpty;

    if (hasTerms) {
      showTermsOfUse?.call(terms: termsResponse);
      return true;
    }

    return false;
  }

  bool _verifyScheduling() {
    final hasScheduling = _profile?.hasScheduling ?? false;
    final isDocumentsCollected = _profile?.documentsCollected ?? false;

    if (isCompanyOpening && isDocumentsCollected && !hasScheduling) {
      goToSheduling?.call();
      return true;
    }

    return false;
  }

  bool _verifyDocuments() {
    final collected = _profile?.documentsCollected ?? false;
    final businessProfile = _profile?.businessProfile;

    if (businessProfile == BusinessProfile.unknown) return false;

    if (!collected) {
      showDocumentCollector?.call(_profile);
      return true;
    }

    return false;
  }

  bool _verifyStatusCompany() {
    final collected = _profile?.documentsCollected ?? false;
    final hasNotViewedInformative =
        _profile?.viewedInformativeDate?.isNull() ?? true;
    final isCompanyOpening =
        _profile?.businessProfile == BusinessProfile.companyOpening;

    const companyReadyToUse = 6;
    final statusCompany = _profile?.cadastralStatus;

    if (isCompanyExchange) return false;

    if (collected &&
        isCompanyOpening &&
        (hasNotViewedInformative || statusCompany != companyReadyToUse)) {
      showStatusCompany?.call();
      return true;
    }

    return false;
  }

  void _changeLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _changeChartLoading(bool isLoading) {
    _isLoadingChart = isLoading;
    notifyListeners();
  }

  bool _verifySubscription() {
    final hasSubscription = _profile?.hasSubscription ?? false;

    if (!hasSubscription) return false;

    showSubscriptionModal?.call();
    return true;
  }

  void _verifyCompanyIsReady() {
    final statusCompany = _profile?.cadastralStatus;
    const companyIsReady = 6;

    if (statusCompany == companyIsReady || isCompanyExchange) {
      _verifyHasCompany(onTapInvoices);
    } else {
      onCompanyIsNotReady?.call();
    }
  }

  void _verifyCompanyDigitalCertificate() {
    final digitalCertificateDeadline =
        _profile?.enterprises?.first.digitalCertificateDeadline;

    final digitalCertificateStatus = validateDigitalCertificateUseCase
        .getDigitalCertificateStatus(digitalCertificateDeadline);

    if (digitalCertificateStatus == DigitalCertificateStatus.expired) {
      onDigitalCertificateExpired?.call();
    }

    if (digitalCertificateStatus == DigitalCertificateStatus.expiring) {
      onDigitalCertificateExpiring?.call();
    }

    notifyListeners();
  }

  @override
  void didTapStatements() {
    _verifyHasCompany(
      () async {
        if (!userHasActiveBankingAccount) {
          return navigateToBankAccountOpening();
        }

        await verifyIfUserHasSeenActiveAccount?.call(() {
          onTapStatements?.call();
        }, () {
          navigateToBankingAccountOnboarding();
        });
      },
    );
  }

  Future<void> getAccountBalance() async {
    try {
      final balance = await getBankAccountStatusUseCase.getAccountBalance();

      _balance = balance;
    } on Error catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar o saldo da conta',
        error: e,
        metadata: LoggerMetadata(
          resource: 'HomeViewModel',
          additionalData: {'action': 'get_account_balance'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar o saldo da conta',
        error: e,
        metadata: LoggerMetadata(
          resource: 'HomeViewModel',
          additionalData: {'action': 'get_account_balance'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao buscar o saldo da conta',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }

  Future<void> getAutomaticPaymentStatus() async {
    try {
      final response = await getAutomaticPaymentStatusUseCase.execute();

      _automaticPayment = response.automaticPayment;
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar o status do pagamento automático',
        error: e,
        metadata: LoggerMetadata(
          resource: 'HomeViewModel',
          additionalData: {'action': 'get_automatic_payment_status'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao buscar o status do pagamento automático',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } on Error catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar o status do pagamento automático',
        error: e,
        metadata: LoggerMetadata(
          resource: 'HomeViewModel',
          additionalData: {'action': 'get_automatic_payment_status'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }

  Future<void> verifyIfUserHasBankingAccount() async {
    try {
      final bankAccountStatus =
          await getBankAccountStatusUseCase.getBankAccountStatus();

      final isBankingAccountPendingBackoffice = getBankAccountStatusUseCase
          .isBankingAccountPendingBackOffice(bankAccountStatus);

      final isBankingAccountNotAvailable = getBankAccountStatusUseCase
          .isBankingAccountNotAvailable(bankAccountStatus);

      if (isBankingAccountPendingBackoffice || isBankingAccountNotAvailable) {
        _userHasBankingAccount = false;
        _userHasActiveBankingAccount = false;
        notifyListeners();
        return;
      }

      _userHasBankingAccount = true;
      _userHasActiveBankingAccount =
          bankAccountStatus == BankAccountStatusEnum.active;
      notifyListeners();
    } on Error catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao verificar se o usuário tem uma conta bancária',
        error: e,
        metadata: LoggerMetadata(
          resource: 'HomeViewModel',
          additionalData: {'action': 'verify_if_user_has_banking_account'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao verificar se o usuário tem uma conta bancária',
        error: e,
        metadata: LoggerMetadata(
          resource: 'HomeViewModel',
          additionalData: {'action': 'verify_if_user_has_banking_account'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao verificar se o usuário tem uma conta bancária',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }

  void navigateToBankAccountOpening() {
    onTapBankAccountOpening?.call();
  }

  void navigateToBankingAccountOnboarding() {
    onNavigateToBankingAccountOnboarding?.call();
  }

  @override
  void cancelPolling() {
    _pollingTimerAccountStatus?.cancel();
  }

  Future<void> fetchPixKey() async {
    try {
      final response = await getPixKeyUseCase.execute();
      _hasPixKey = response.key.isNotNull();
      _pixKey = response.key ?? '';
      notifyListeners();
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar a chave pix',
        error: e,
        metadata: LoggerMetadata(
          resource: 'HomeViewModel',
          additionalData: {'action': 'fetch_pix_key'},
          response: {
            'error_message': e.response?.data?['message'],
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }

  void _checkTaxesAlert({required List<BankingTaxes> taxes}) {
    final pendingTaxes = PendingTaxesAlert();
    final result = pendingTaxes.execute(results: taxes);

    final firstDeadline = taxes.isEmpty
        ? null
        : taxes
            .reduce((a, b) => a.deadline.isBefore(b.deadline) ? a : b)
            .deadline;

    if (result == PendingAlertType.regular) _homeAlerts.addPaidTax();
    if (result == PendingAlertType.paid) _homeAlerts.addPaidTax();
    if (result == PendingAlertType.overdue) {
      _homeAlerts.addOverdueTax(
        accountBalance: _balance.toDouble(),
        automaticPayment: automaticPayment,
        totalTaxValue: _totalPendingTaxes,
      );
    }

    final deadline = firstDeadline ?? PendingTaxesAlert.taxesDateLimit;

    final isProximoVencimento = pendingTaxes.isClosingOverdue(
      alert: result,
      deadline: deadline,
      currentDate: DateTime.now(),
    );

    if (isProximoVencimento) {
      _homeAlerts.addPendingClosingAlert(
          taxDueDate: deadline.mmmDD(),
          accountBalance: _balance.toDouble(),
          automaticPayment: automaticPayment,
          totalTaxValue: _totalPendingTaxes);
    } else {
      _homeAlerts.addPendingAlert(
        automaticPayment: automaticPayment,
        taxDueDate: deadline.mmmDD(),
      );
    }

    notifyListeners();
  }

  Future<void> getNotificationsCount() async {
    try {
      final count = await getNotificationsCountUseCase.execute();
      _totalNotificationsUnread = count;
      notifyListeners();
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar o número de notificações',
        error: e,
        metadata: LoggerMetadata(
          resource: 'HomeViewModel',
          additionalData: {'action': 'get_notifications_count'},
          response: {
            'error_message': e.response?.data?['message'],
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } on Error catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar o número de notificações',
        error: e,
        metadata: LoggerMetadata(
          resource: 'HomeViewModel',
          additionalData: {'action': 'get_notifications_count'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }

  Future<void> getTaxesUseCase() async {
    try {
      final result = await getTaxes.execute();

      bankingTaxes = result;

      final pending = result.where((element) =>
          element.status == BankingTaxStatus.pending ||
          element.status == BankingTaxStatus.expired);

      _totalPendingTaxes = pending.fold(0,
          (previousValue, element) => previousValue + element.value.toDouble());

      notifyListeners();
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar o número de notificações',
        error: e,
        metadata: LoggerMetadata(
          resource: 'HomeViewModel',
          additionalData: {'action': 'get_notifications_count'},
          response: {
            'error_message': e.response?.data?['message'],
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } on Error catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar o número de notificações',
        error: e,
        metadata: LoggerMetadata(
          resource: 'HomeViewModel',
          additionalData: {'action': 'get_notifications_count'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }

  @override
  ListHomeAlerts get sortedHomeAlerts => _homeAlerts;
}
