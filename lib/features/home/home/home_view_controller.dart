import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../shared/caveo_app.dart';
import '../../../shared/models/myself_model.dart';
import '../../../shared/repositories/nps_survicate_repository.dart';
import '../../../shared/screens/forms/empresa/empresa_form.dart';
import '../../../shared/services/logger/logger.dart';
import '../../../shared/services/rum/rum_metrics_service.dart';
import '../../../shared/services/storage_service.dart';
import '../../../shared/services/survicate/nps_survicate_service.dart';
import '../../../shared/services/survicate/survicate_service.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/app_routes.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/push_notification.dart';
import '../../banking/banking_factory.dart';
import '../../banking/models/terms.dart';
import '../../extract/extract_factory.dart';
import '../../menu/menu_factory.dart';
import '../../menu/registration_steps/registration_steps_view_controller.dart';
import '../../month_closure/month_closure_factory.dart';
import '../../monthly_report/monthly_report_factory.dart';
import '../../notifications/notifications_factory.dart';
import '../../renewal_subscription/renewal_subscription_factory.dart';
import '../../scheduling/di/scheduling_factory.dart';
import '../../services/di/service_factory.dart';
import 'home_view.dart';
import 'home_view_model.dart';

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
  void Function()? showSubscriptionModal;

  void Function()? onTapBankAccountOpening;

  void Function()? onTapNotifications;

  void Function()? onHomeError;

  Future<void> loadContent();
  Future<void> loadInitialContent();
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
    
    // ✅ Carrega conteúdo E verifica NPS logo depois
    widget.viewModel.loadInitialContent().then((_) {
      // Aguarda um frame adicional para garantir que UI está pronta
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _checkAndShowNpsSurvey();
      });
    });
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

    widget.viewModel.onTapMenu = () {
      Navigator.pushNamed(context, MenuFactory.menuRoute);
    };

    widget.viewModel.onTapMonthClosure = () {
      Navigator.pushNamed(context, MonthClosureFactory.route);
    };

    widget.viewModel.onTapBankStatement = () {
      Navigator.pushNamed(context, ExtractFactory.route);
    };

    widget.viewModel.onTapServices = () {
      Navigator.pushNamed(context, ServiceFactory.serviceListRoute);
    };

    widget.viewModel.onTapInvoices = () {
      Navigator.pushNamed(context, AppRoutes.invoice);
    };

    widget.viewModel.onTapTaxes = () {
      Navigator.pushNamed(context, BankingFactory.listTaxesRoute);
    };

    widget.viewModel.onTapMonthlyReport = () {
      Navigator.pushNamed(context, MonthlyReportFactory.monthlyReportRoute);
    };

    widget.viewModel.onTapCompanyRegister = () {
      Navigator.pushNamed(context, CompanyForm.route);
    };

    widget.viewModel.onHomeError = () {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          'home/error',
          (route) => false,
        );
      });
    };

    widget.viewModel.onTapTransfers = () async {
      await Navigator.pushNamed(
        context,
        BankingFactory.transferRequestAmountRoute,
      );
    };

    widget.viewModel.onTapBankAccountOpening = () {
      Navigator.pushNamed(context, BankingFactory.onboardingBankingRoute);
    };

    widget.viewModel.verifyIfUserHasSeenActiveAccount =
        (void Function()? onCompleted, void Function()? onFalse) async {
          final storage = context.read<StorageService>();

          final verification = await storage.getSecureValue(
            key: Constants.activeBankingAccountStorage,
          );

          if (verification == 'true' && verification != null) {
            onCompleted?.call();
            return;
          }

          onFalse?.call();
        };

    widget.viewModel.onNavigateToBankingAccountOnboarding = () {
      Navigator.pushNamed(context, BankingFactory.onboardingBankingRoute);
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
          Navigator.pushNamed(context, RenewalSubscriptionFactory.route);
        },
        onTapCancelButton: () {
          EventTrigger.triggerEvent(event: Event.clicouEmAssinarDepois);
          Navigator.pop(context);
        },
      );
    };

    widget.viewModel.showTermsOfUse = ({required List<Term> terms}) async {
      await Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.terms,
        (route) => false,
      );
    };

    widget.viewModel.showDocumentCollector = (profile) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/onboarding',
        (route) => false,
        arguments: profile,
      );
    };

    widget.viewModel.showStatusCompany = () {
      Navigator.pushReplacementNamed(
        context,
        RegistrationStepsViewController.route,
      ).then((_) {});
    };

    widget.viewModel.goToSheduling = () {
      Navigator.pushNamed(context, SchedulingFactory.schedulingHomeRoute);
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
        onTapCancelButton: Navigator.of(context).pop,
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
        actionSpacingBottom: 16,
      );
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
        actionSpacingBottom: 16,
      );
    };

    widget.viewModel.onTapStatements = () {
      Navigator.pushNamed(context, BankingFactory.statementsRoute);
    };

    widget.viewModel.showErrorMessage = (String description) {
      showDefaultBottomSheet(
        context: context,
        title: 'Erro',
        iconPath: Constants.icRedClosePath,
        message: description,
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
        height: 370,
      );
    };

    widget.viewModel.onTapNotifications = () {
      Navigator.pushNamed(context, NotificationsFactory.notificationsListRoute);
    };
  }

  Future<void> _onTapIssueDigitalCertificate() async {
    const whatsappUrl =
        'https://wa.me/${Constants.whatsappDigigitalCertificateIssuer}';

    final canLaunchWhatsapp = await canLaunchUrl(Uri.parse(whatsappUrl));

    await EventTrigger.triggerEvent(
      event: Event.clicouEmEmitirCertificadoDigital,
    );

    if (!mounted) {
      return;
    }

    if (!canLaunchWhatsapp) {
      Navigator.of(context).pop();

      showDefaultBottomSheet(
        context: context,
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: l10n.alertTryAgainLaterTitle,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );

      return;
    }

    Navigator.of(context).pop();

    await launchUrl(Uri.parse(whatsappUrl));
  }

  Future<void> _initializeFirebaseMessaging() async {
    try {
      await Provider.of<PushNotification>(context, listen: false).init();

      if (!mounted) {
        return;
      }

      await Provider.of<PushNotification>(
        context,
        listen: false,
      ).saveToken(context);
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
        'DioException - Request: ${request.method} ${request.path} - Response: ${response?.statusCode} ${response?.data}',
      );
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

  /// Verifica e exibe pesquisa NPS automaticamente via Survicate
  ///
  /// Este método é chamado após o carregamento inicial da Home.
  /// Consulta a API para verificar se há uma pesquisa NPS pendente
  /// e dispara o modal do Survicate automaticamente.
  ///
  /// Falhas são tratadas silenciosamente para não impactar a UX.
  Future<void> _checkAndShowNpsSurvey() async {
    // 🔍 LOG INICIAL - Verifica se método foi chamado
    LoggerService.info(
      '🚀 [NPS] _checkAndShowNpsSurvey INICIADO',
      metadata: const LoggerMetadata(
        resource: 'HomeViewController',
        additionalData: {'action': 'nps_check_method_called'},
      ),
    );

    try {
      // Obtém dados do NPS que já vieram no UserProfile (via myself)
      LoggerService.info(
        '📋 [NPS] Obtendo dados NPS do UserProfile',
        metadata: const LoggerMetadata(
          resource: 'HomeViewController',
          additionalData: {'action': 'nps_get_from_profile'},
        ),
      );

      final userProfile = (widget.viewModel as HomeViewModel).userProfile;
      final npsData = userProfile.nps;

      LoggerService.info(
        '✅ [NPS] Dados NPS obtidos do UserProfile',
        metadata: LoggerMetadata(
          resource: 'HomeViewController',
          additionalData: {
            'action': 'nps_data_obtained',
            'hasNpsData': npsData != null,
            'npsId': npsData?.id,
            'event': npsData?.event,
            'show': npsData?.shouldShowSurvey,
          },
        ),
      );

      // Verifica se há dados de NPS e se deve exibir
      if (npsData == null || !npsData.shouldShowSurvey) {
        LoggerService.info(
          '❌ [NPS] Nenhuma pesquisa NPS pendente para exibir',
          metadata: LoggerMetadata(
            resource: 'HomeViewController',
            userId: userProfile.userId,
            additionalData: {
              'action': 'check_nps_survey_no_pending',
              'hasNpsData': npsData != null,
              'shouldShow': npsData?.shouldShowSurvey,
            },
          ),
        );
        return;
      }

      if (npsData.event == null || npsData.event!.isEmpty) {
        LoggerService.warn(
          '⚠️ [NPS] Pesquisa NPS sem evento configurado',
          metadata: LoggerMetadata(
            resource: 'HomeViewController',
            userId: userProfile.userId,
            additionalData: {
              'action': 'check_nps_survey_no_event',
              'surveyId': npsData.id,
              'npsData': npsData.toJson(),
            },
          ),
        );
        return;
      }

      // 🔍 LOG: Evento que será disparado
      LoggerService.info(
        '🎯 [NPS] Disparando evento do Survicate',
        metadata: LoggerMetadata(
          resource: 'HomeViewController',
          userId: userProfile.userId,
          additionalData: {
            'action': 'invoke_survicate_event',
            'surveyId': npsData.id,
            'event': npsData.event,
          },
        ),
      );

      // Track NPS check start
      RUMMetricsService.trackFeatureUsage(
        feature: 'nps_survey',
        action: 'check_started',
        additionalData: {'screen': 'home_screen', 'user_id': userProfile.userId},
      );

      // 🎯 Obtém service via Provider
      final npsSurvicateService = context.read<NpsSurvicateService>();

      // ⏱️ Aguarda 500ms para garantir que Survicate registrou a tela
      await Future.delayed(const Duration(milliseconds: 500));

      LoggerService.info(
        '⏱️ [NPS] Aguardou delay para Survicate registrar tela',
        metadata: LoggerMetadata(
          resource: 'HomeViewController',
          userId: userProfile.userId,
          additionalData: {'action': 'survicate_delay_completed'},
        ),
      );

      // 🔑 Identifica o usuário no Survicate (CRÍTICO!)
      SurvicateService.setUserTrait(
        UserTrait.userId(userProfile.userId),
      );

      LoggerService.info(
        '👤 [SURVICATE] Usuário identificado no Survicate',
        metadata: LoggerMetadata(
          resource: 'HomeViewController',
          userId: userProfile.userId,
          additionalData: {
            'action': 'survicate_user_identified',
            'userId': userProfile.userId,
          },
        ),
      );

      // Dispara o evento do Survicate diretamente
      SurvicateService.invokeEvent(npsData.event!);

      LoggerService.info(
        '✅ [NPS] Evento disparado com sucesso: ${npsData.event}',
        metadata: LoggerMetadata(
          resource: 'HomeViewController',
          userId: userProfile.userId,
          additionalData: {
            'action': 'event_invoked',
            'surveyId': npsData.id,
            'event': npsData.event,
          },
        ),
      );

      // ✅ Marca como visualizada (produção)
      if (npsData.id != null) {
        final repository = context.read<NpsSurveyRepository>();
        await repository.markAsViewed(npsData.id!);
        
        LoggerService.info(
          '✅ [NPS] Pesquisa marcada como visualizada',
          metadata: LoggerMetadata(
            resource: 'HomeViewController',
            userId: userProfile.userId,
            additionalData: {
              'action': 'mark_as_viewed',
              'surveyId': npsData.id,
            },
          ),
        );
      }

      // Track NPS check success
      RUMMetricsService.trackFeatureUsage(
        feature: 'nps_survey',
        action: 'check_completed',
        additionalData: {'screen': 'home_screen', 'user_id': userProfile.userId},
      );
    } on Exception catch (e) {
      LoggerService.error(
        '❌ [NPS] Erro ao verificar pesquisa NPS',
        error: e,
        metadata: LoggerMetadata(
          resource: 'HomeViewController',
          additionalData: {'action': 'check_nps_survey_error', 'error': e.toString()},
        ),
      );

      // Track NPS check error
      RUMMetricsService.trackFeatureUsage(
        feature: 'nps_survey',
        action: 'check_failed',
        additionalData: {'screen': 'home_screen', 'error': e.toString()},
      );
    }
  }
}
