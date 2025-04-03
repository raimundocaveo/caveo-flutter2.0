import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../shared/caveo_app.dart';
import '../../../shared/models/myself_model.dart';
import '../../../shared/screens/forms/empresa/empresa_form.dart';
import '../../../shared/services/auth_service.dart';
import '../../../shared/services/storage_service.dart';
import '../../../support/components/privacy_policy_v2.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/extensions/popup_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/push_notification.dart';
import '../../banking/banking_factory.dart';
import '../../banking/models/terms.dart';
import '../../extract/extract_factory.dart';
import '../../invoice/invoice_factory.dart';
import '../../menu/menu_factory.dart';
import '../../menu/registration_steps/registration_steps_view_controller.dart';
import '../../month_closure/month_closure_factory.dart';
import '../../monthly_report/monthly_report_factory.dart';
import '../../notifications/notifications_factory.dart';
import '../../nps/model/nps_arguments.dart';
import '../../nps/nps_factory.dart';
import '../../onboarding/onboarding_factory.dart';
import '../../renewal_subscription/renewal_subscription_factory.dart';
import '../../scheduling/di/scheduling_factory.dart';
import '../../services/di/service_factory.dart';
import '../../taxes/month_taxes/month_taxes_view_controller.dart';
import '../../taxes/overdue_taxes/overdue_taxes_view_controller.dart';
import 'home_view.dart';

abstract class HomeProtocol extends HomeViewModelProtocol {
  void Function()? onTapMenu;
  void Function()? onTapTaxes;
  void Function()? onTapServices;
  void Function()? onTapInvoices;
  void Function({ required List<Term> terms })? showTermsOfUse;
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
  void Function()? onOverdueTaxesExpired;
  void Function(String description)? showErrorMessage;
  void Function()? onOverdueTaxesExpiring;
  Future<void> Function(void Function()? onCompleted, void Function()? onFalse)? verifyIfUserHasSeenActiveAccount;
  void Function()? onNavigateToBankingAccountOnboarding;

  void Function()? showStatusCompany;
  void Function(NpsArguments npsArguments)? showNps;
  void Function()? showSubscriptionModal;

  void Function()? onTapBankAccountOpening;

  void Function()? onTapNotifications;

  Future<void> loadContent();
  Future<void> loadInitialContent();
  void verifyNextNps();
  void cancelPolling();

  bool get hasPixKey;
}

class HomeViewController extends StatefulWidget {
  final HomeProtocol viewModel;

  const HomeViewController({required this.viewModel, super.key});

  @override
  State<HomeViewController> createState() => _HomeViewControllerState();
}

class _HomeViewControllerState extends State<HomeViewController> with WidgetsBindingObserver, RouteAware {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeFirebaseMessaging();
    _bind();
    widget.viewModel.loadInitialContent();
    WidgetsFlutterBinding.ensureInitialized().addPostFrameCallback((_) => initPlugin());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    routeObserver.unsubscribe(this);
    widget.viewModel.cancelPolling();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Reload content when the app comes back to the foreground
      widget.viewModel.loadContent();
    } else if (state == AppLifecycleState.inactive || state == AppLifecycleState.paused) {
      // Cancel polling when the app goes into the background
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
    widget.viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return HomeView(viewModel: widget.viewModel);
  }

  Future<void> initPlugin() async {
    final status = await AppTrackingTransparency.trackingAuthorizationStatus;
    
    if (status != TrackingStatus.notDetermined || !mounted) {
      return;
    }

    await showCustomTrackingDialog(context);

    await Future.delayed(const Duration(milliseconds: 200));

    await AppTrackingTransparency.requestTrackingAuthorization();
  }

   Future<void> showCustomTrackingDialog(BuildContext context) async =>
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Ajude a melhorar sua experiência'),
          content: const Text(
            'Podemos usar seus dados para oferecer conteúdos mais relevantes e personalizados. Sua privacidade é nossa prioridade, e você pode gerenciar isso a qualquer momento.'
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Não permitir'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Permitir'),
            ),
          ],
        ),
      );


  void _bind() {
    final l10n = Localize.instance.l10n;

    widget.viewModel.showNps = (npsArguments) {
      Navigator.pushNamed(context, NpsFactory.route, arguments: npsArguments);
    };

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
      Navigator.pushNamed(context, InvoiceFactory.invoiceListRoute);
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

    widget.viewModel.onTapTransfers = () async {
      await Navigator.pushNamed(context, BankingFactory.transferRequestAmountRoute);
    };

    widget.viewModel.onTapBankAccountOpening = () {
      Navigator.pushNamed(context, BankingFactory.onboardingBankingRoute);
    };

    widget.viewModel.verifyIfUserHasSeenActiveAccount = (void Function()? onCompleted, void Function()? onFalse) async {
      final storage = context.read<StorageService>();

      final verification = await storage.getSecureValue(key: Constants.activeBankingAccountStorage); // TODO: save this on database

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
        iconPath: Constants.imgNotificationPath,
        title: l10n.homeViewRenewalLabel,
        message: l10n.homeViewDontIdentifyPaymentLabel,
        cancelButtonLabel: l10n.homeViewRenewalLateInputTitle,
        confirmButtonLabel: l10n.homeViewRenewalConfirmInputTitle,
        onTapConfirmButton: () {
          EventTrigger.triggerEvent(event: Event.clicou_em_assinar_novamente);
          Navigator.pushNamed(context, RenewalSubscriptionFactory.route);
        },
        onTapCancelButton: () {
          EventTrigger.triggerEvent(event: Event.clicou_em_assinar_depois);
          Navigator.pop(context);
        },
      );
    };

    widget.viewModel.showTermsOfUse = ({ required List<Term> terms }) async {
      return await showModalBottomSheet(
        context: context,
        enableDrag: true,
        isDismissible: true,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        builder: (context) => PopScope(
          onPopInvoked: (didPop) {},
          child: Wrap(
            children: [
              PrivacyPolicyV2(
                title: 'Termos de uso e\npolíticade privacidade',
                iconPath: Constants.icTerms,
                onComplete: () async {
                  try {
                    final authService = Provider.of<AuthService>(context, listen: false);

                    await authService.saveAcceptedTermsOfServiceBanking();
                  } on DioException catch (e) {
                    final message = e.response?.data['message'];

                    await Sentry.captureException(
                      message,
                      stackTrace: e.stackTrace,
                    );
                  }
                },
                terms: terms
              ),
            ],
          ),
        ),
      );
    };

    widget.viewModel.showDocumentCollector = (profile) {
      Navigator.pushNamed(context, OnboardingFactory.documentSendRoute,
          arguments: profile);
    };

    widget.viewModel.showStatusCompany = () {
      Navigator.pushNamed(context, RegistrationStepsViewController.route)
          .then((_) {
        widget.viewModel.verifyNextNps();
      });
    };

    widget.viewModel.goToSheduling = () {
      Navigator.pushNamed(context, SchedulingFactory.schedulingHomeRoute);
    };

    widget.viewModel.onCompanyIsNotReady = () {
      showDefaultBottomSheet(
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

    widget.viewModel.onOverdueTaxesExpiring = () {
      showDefaultPopUp(
        iconPath: Constants.icCalendar3dYellow,
        message: l10n.overdueTaxesExpiringMessage,
        confirmButtonLabel: 'Ok!',
        buttonFontSize: 16,
        onTapConfirmButton: () {
          Navigator.pushNamed(context, MonthTaxesViewController.route);
        },
      );
    };

    widget.viewModel.onOverdueTaxesExpired = () {
      final expirationDate = widget.viewModel.expirationInvoiceDate;

      final expirationDateWithoutYear =
          expirationDate.substring(0, expirationDate.length - 5);

      showDefaultPopUp(
        iconPath: Constants.icAttention3dYellow,
        message: l10n.overdueTaxesExpiredMessage(expirationDateWithoutYear),
        confirmButtonLabel: 'Recalcular meus Impostos',
        buttonFontSize: 16,
        messageFontSize: 13,
        onTapConfirmButton: () async {
          await Navigator.pushNamed(context, OverdueTaxesViewController.route,
              arguments: {
                'expirationDate': expirationDate,
              });

          if (mounted) {
            Navigator.pop(context);
          }
        },
      );
    };

    widget.viewModel.onTapStatements = () {
      Navigator.pushNamed(context, BankingFactory.statementsRoute);
    };

    widget.viewModel.showErrorMessage = (String description) {
      showDefaultBottomSheet(
        title: 'Erro',
        iconPath: Constants.icRedClosePath,
        message: description,
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
        height: 370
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
        event: Event.clicou_em_emitir_certificado_digital);

    if (!mounted) {
      return;
    }

    if (!canLaunchWhatsapp) {
      Navigator.of(context).pop();

      showDefaultBottomSheet(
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

      if(!mounted) {
        return;
      }

      await Provider.of<PushNotification>(context, listen: false).saveToken(context);
    } on DioException catch (error, stackTrace) {
      final request = error.requestOptions;
      final response = error.response;

      await Sentry.captureMessage(
        'Failed to save push token',
        withScope: (scope) {
          scope.setContexts('error_response_data', error.response?.data);
          scope.setContexts('error_message', error.message);
          scope.setContexts('error_message', error.message);
          scope.setContexts('status_code', response?.statusCode);
          scope.setContexts('request_url', request.uri.toString());
          scope.setContexts('request_method', request.method);
          scope.setContexts('request_headers', request.headers);
          scope.setContexts('request_data', request.data);
          scope.setContexts('response_data', response?.data);
          scope.setContexts('stack_trace', stackTrace.toString());
        },
      );
    }
  }
}
