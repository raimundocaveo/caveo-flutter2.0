import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../config/router/routes/home_routes.dart';
import '../../../config/router/routes/misc_routes.dart';
import '../../../config/router/routes/onboarding_routes.dart';
import '../../../shared/caveo_app.dart';
import '../../../shared/models/myself_model.dart';
import '../../../shared/services/logger/logger.dart';
import '../../../shared/services/rum/rum_metrics_service.dart';
import '../../../shared/services/storage_service.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/push_notification.dart';
import '../../banking/banking_factory.dart';
import '../../banking/models/terms.dart';
import '../../notifications/notifications_factory.dart';
import '../../nps/model/nps_arguments.dart';
import 'home_view.dart';

abstract class HomeProtocol extends HomeViewModelProtocol {
  void Function()? onTapMenu;
  void Function()? onTapTaxes;
  void Function()? onTapServices;
  void Function()? onTapInvoices;
  void Function({required List<Term> terms})? showTermsOfUse;
  void Function()? onTapMonthClosure;
  void Function()? onTapBankStatement;
  void Function()? onTapMonthlyReport;
  void Function()? onTapCompanyRegister;
  void Function()? onTapTransfers;
  void Function()? onTapStatements;
  void Function()? onCompanyIsNotReady;
  void Function()? goToSheduling;
  void Function(Myself? profile)? showDocumentCollector;
  void Function()? onDigitalCertificateExpiring;
  void Function()? onDigitalCertificateExpired;

  void Function(String description)? showErrorMessage;
  void Function()? onOverdueTaxesExpiring;
  Future<void> Function(void Function()? onCompleted, void Function()? onFalse)?
      verifyIfUserHasSeenActiveAccount;
  void Function()? onNavigateToBankingAccountOnboarding;

  void Function()? showStatusCompany;
  void Function(NpsArguments npsArguments)? showNps;
  void Function()? showSubscriptionModal;

  void Function()? onTapBankAccountOpening;

  void Function()? onTapNotifications;

  void Function()? onHomeError;

  Future<void> loadContent();
  Future<void> loadInitialContent();
  void verifyNextNps();
  void cancelPolling();
}

class HomeViewController extends StatefulWidget {
  final HomeProtocol viewModel;

  const HomeViewController({required this.viewModel, super.key});

  @override
  State<HomeViewController> createState() => _HomeViewControllerState();
}

class _HomeViewControllerState extends State<HomeViewController>
    with WidgetsBindingObserver, RouteAware {
  final l10n = Localize.instance.l10n;
  late final DateTime _controllerStartTime;
  late final Stopwatch _controllerStopwatch;

  @override
  void initState() {
    super.initState();
    _controllerStartTime = DateTime.now();
    _controllerStopwatch = Stopwatch()..start();

    LoggerService.info(
      'Home screen inicializada',
      metadata: const LoggerMetadata(
        resource: 'HomeViewController',
        additionalData: {'action': 'home_init'},
      ),
    );

    // Track home screen initialization
    RUMMetricsService.trackFeatureUsage(
      feature: 'home_controller',
      action: 'initialized',
      additionalData: {
        'screen': 'home_screen',
        'init_time': _controllerStartTime.toIso8601String(),
      },
    );

    WidgetsBinding.instance.addObserver(this);
    _initializeFirebaseMessaging();
    _bind();
    widget.viewModel.loadInitialContent();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    routeObserver.unsubscribe(this);
    widget.viewModel.cancelPolling();

    // Track home controller lifecycle
    final controllerDuration = _controllerStopwatch.elapsed;
    RUMMetricsService.trackUserJourney(
      journeyStep: 'home_controller_disposed',
      screen: 'home_screen',
      timeOnScreen: controllerDuration,
      additionalData: {
        'controller_duration_ms': controllerDuration.inMilliseconds,
        'dispose_time': DateTime.now().toIso8601String(),
      },
    );

    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    LoggerService.debug(
      'Estado do ciclo de vida do app alterado',
      metadata: LoggerMetadata(
        resource: 'HomeViewController',
        additionalData: {'action': 'app_lifecycle_change'},
        response: {'new_state': state.toString()},
      ),
    );

    // Track app lifecycle changes
    RUMMetricsService.trackFeatureUsage(
      feature: 'app_lifecycle',
      action: 'state_changed',
      additionalData: {
        'screen': 'home_screen',
        'new_state': state.toString(),
        'time_on_screen_ms': _controllerStopwatch.elapsed.inMilliseconds,
      },
    );

    if (state == AppLifecycleState.resumed) {
      // Reload content when the app comes back to the foreground
      LoggerService.info(
        'App retornou ao primeiro plano, recarregando conteúdo',
        metadata: const LoggerMetadata(
          resource: 'HomeViewController',
          additionalData: {'action': 'app_resumed'},
        ),
      );

      // Track app resume
      RUMMetricsService.trackFeatureUsage(
        feature: 'app_lifecycle',
        action: 'app_resumed',
        additionalData: {
          'screen': 'home_screen',
          'time_on_screen_ms': _controllerStopwatch.elapsed.inMilliseconds,
        },
      );

      widget.viewModel.loadContent();
    } else if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      // Cancel polling when the app goes into the background
      LoggerService.info(
        'App foi para segundo plano, cancelando polling',
        metadata: const LoggerMetadata(
          resource: 'HomeViewController',
          additionalData: {'action': 'app_backgrounded'},
        ),
      );

      // Track app background
      RUMMetricsService.trackFeatureUsage(
        feature: 'app_lifecycle',
        action: 'app_backgrounded',
        additionalData: {
          'screen': 'home_screen',
          'time_on_screen_ms': _controllerStopwatch.elapsed.inMilliseconds,
        },
      );

      widget.viewModel.cancelPolling();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didPopNext() {
    LoggerService.info(
      'Usuário retornou para a home screen',
      metadata: const LoggerMetadata(
        resource: 'HomeViewController',
        additionalData: {'action': 'route_pop_next'},
      ),
    );

    // Track navigation back to home
    RUMMetricsService.trackUserJourney(
      journeyStep: 'returned_to_home',
      screen: 'home_screen',
      timeOnScreen: _controllerStopwatch.elapsed,
      additionalData: {
        'navigation_type': 'pop_next',
        'time_on_screen_ms': _controllerStopwatch.elapsed.inMilliseconds,
      },
    );

    widget.viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return HomeView(viewModel: widget.viewModel);
  }

  void _bind() {
    final l10n = Localize.instance.l10n;

    widget.viewModel.showNps = (npsArguments) {
      context.pushNamed('nps', extra: npsArguments);
    };

    widget.viewModel.onTapMenu = () {
      context.pushNamed('menu');
    };

    widget.viewModel.onTapMonthClosure = () {
      const MonthClosureRoute().push(context);
    };

    widget.viewModel.onTapBankStatement = () {
      const ExtractRoute().push(context);
    };

    widget.viewModel.onTapServices = () {
      context.pushNamed('serviceList');
    };

    widget.viewModel.onTapInvoices = () {
      context.pushNamed('invoice');
    };

    widget.viewModel.onTapTaxes = () {
      context.pushNamed('listTaxes');
    };

    widget.viewModel.onTapMonthlyReport = () {
      const MonthlyReportRoute().push(context);
    };

    widget.viewModel.onTapCompanyRegister = () {
      const CompanyFormRoute().push(context);
    };

    widget.viewModel.onHomeError = () {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        const HomeErrorRoute().go(context);
      });
    };

    widget.viewModel.onTapTransfers = () async {
      await context.pushNamed('transferRequestAmount');
    };

    widget.viewModel.onTapBankAccountOpening = () {
      context.pushNamed('onboardingBanking');
    };

    widget.viewModel.verifyIfUserHasSeenActiveAccount =
        (void Function()? onCompleted, void Function()? onFalse) async {
      final storage = context.read<StorageService>();

      final verification = await storage.getSecureValue(
          key: Constants.activeBankingAccountStorage);

      if (verification == 'true' && verification != null) {
        onCompleted?.call();
        return;
      }

      onFalse?.call();
    };

    widget.viewModel.onNavigateToBankingAccountOnboarding = () {
      context.pushNamed('onboardingBanking');
    };

    widget.viewModel.showSubscriptionModal = () {
      showDefaultBottomSheet(
        context: context,
        iconPath: Constants.imgNotificationPath,
        title: l10n.homeViewRenewalLabel,
        message: l10n.homeViewDontIdentifyPaymentLabel,
        cancelButtonLabel: l10n.homeViewRenewalLateInputTitle,
        confirmButtonLabel: l10n.homeViewRenewalConfirmInputTitle,
        onTapConfirmButton: () {
          EventTrigger.triggerEvent(event: Event.clicouEmAssinarNovamente);
          const RenewalSubscriptionRoute().go(context);
        },
        onTapCancelButton: () {
          EventTrigger.triggerEvent(event: Event.clicouEmAssinarDepois);
          context.pop();
        },
      );
    };

    widget.viewModel.showTermsOfUse = ({required List<Term> terms}) async {
      const TermsRoute().go(context);
    };

    widget.viewModel.showDocumentCollector = (profile) {
      context.go('/onboarding', extra: profile);
    };

    widget.viewModel.showStatusCompany = () {
      context.pushNamed('registrationSteps').then((_) {
        widget.viewModel.verifyNextNps();
      });
    };

    widget.viewModel.goToSheduling = () {
      context.pushNamed('schedulingHome');
    };

    widget.viewModel.onCompanyIsNotReady = () {
      showDefaultBottomSheet(
        context: context,
        title: l10n.alertAttentionTitle,
        iconPath: Constants.icWarning,
        message: l10n.alertInvoiceCompanyTitle,
        buttonFontSize: 16,
        titleFontSize: 20,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: context.pop,
      );  
    };

    widget.viewModel.onDigitalCertificateExpiring = () {
      showDefaultBottomSheet(
          context: context,
          iconPath: Constants.icCalendar3d,
          title: l10n.alertAttentionTitle,
          message: l10n.homeViewDigitalCertificateMessage,
          confirmButtonLabel: l10n.homeViewDigitalCertificateConfirm,
          buttonFontSize: 16,
          titleFontSize: 20,
          onTapConfirmButton: _onTapIssueDigitalCertificate,
          height: 425,
          actionSpacingTop: 8,
          actionSpacingBottom: 16);
    };

    widget.viewModel.onDigitalCertificateExpired = () {
      showDefaultBottomSheet(
          context: context,
          iconPath: Constants.icAttention,
          title: l10n.homeViewDigitalCertificateExpiredAlertTitle,
          message: l10n.homeViewDigitalCertificateExpiredMessage,
          confirmButtonLabel: l10n.homeViewDigitalCertificateConfirm,
          buttonFontSize: 16,
          titleFontSize: 20,
          onTapConfirmButton: _onTapIssueDigitalCertificate,
          height: 425,
          actionSpacingTop: 8,
          actionSpacingBottom: 16);
    };

    widget.viewModel.onTapStatements = () {
      context.push(BankingFactory.statementsRoute);
    };

    widget.viewModel.showErrorMessage = (String description) {
      showDefaultBottomSheet(
          context: context,
          title: 'Erro',
          iconPath: Constants.icRedClosePath,
          message: description,
          cancelButtonLabel: 'Fechar',
          onTapCancelButton: context.pop,
          height: 370);
    };

    widget.viewModel.onTapNotifications = () {
      context.push(NotificationsFactory.notificationsListRoute);
    };
  }

  Future<void> _onTapIssueDigitalCertificate() async {
    const whatsappUrl =
        'https://wa.me/${Constants.whatsappDigigitalCertificateIssuer}';

    final canLaunchWhatsapp = await canLaunchUrl(Uri.parse(whatsappUrl));

    await EventTrigger.triggerEvent(
        event: Event.clicouEmEmitirCertificadoDigital);

    if (!mounted) {
      return;
    }

    if (!canLaunchWhatsapp) {
      context.pop();

      showDefaultBottomSheet(
        context: context,
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: l10n.alertTryAgainLaterTitle,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: context.pop,
      );

      return;
    }

    context.pop();

    await launchUrl(Uri.parse(whatsappUrl));
  }

  Future<void> _initializeFirebaseMessaging() async {
    try {
      await Provider.of<PushNotification>(context, listen: false).init();

      if (!mounted) {
        return;
      }

      await Provider.of<PushNotification>(context, listen: false)
          .saveToken(context);
    } on DioException catch (error, stackTrace) {
      final request = error.requestOptions;
      final response = error.response;
      final errorMessage = error.response?.data?.toString() ?? error.message ?? '';
      
      // Don't log APNS token errors as they're handled gracefully with retries
      if (errorMessage.contains('apns-token-not-set') ||
          errorMessage.contains('APNS token has not been received')) {
        return;
      }
      
      debugPrint(
          'DioException - Request: ${request.method} ${request.path} - Response: ${response?.statusCode} ${response?.data}');
      debugPrintStack(stackTrace: stackTrace);

      LoggerService.error(
        'Erro ao salvar token de push',
        error: error,
        metadata: LoggerMetadata(
          resource: 'HomeViewController',
          additionalData: {
            'action': 'save_push_token',
            'request_url': request.uri.toString(),
            'request_method': request.method,
            'request_headers': request.headers,
            'request_data': request.data,
            'response_data': response?.data,
            'stack_trace': stackTrace.toString(),
          },
          response: {
            'error_message': error.response?.data?['message'],
            'status_code': error.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } on Exception catch (error, stackTrace) {
      final errorMessage = error.toString();
      
      // Don't log APNS token errors as they're handled gracefully with retries
      if (errorMessage.contains('apns-token-not-set') ||
          errorMessage.contains('APNS token has not been received')) {
        return;
      }
      
      LoggerService.error(
        'Erro ao inicializar Firebase Messaging',
        error: error,
        metadata: LoggerMetadata(
          resource: 'HomeViewController',
          additionalData: {
            'action': 'initialize_firebase_messaging',
          },
          response: {
            'error_message': errorMessage,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }
}
