import 'package:flutter/material.dart';

import '../../features/auth/ui/change_password_screen.dart';
import '../../features/auth/ui/change_password_success_screen.dart';
import '../../features/auth/ui/email_screen.dart';
import '../../features/auth/ui/forgot_password_screen.dart';
import '../../features/auth/ui/password_screen.dart';
import '../../features/auth/ui/reset_password_success_screen.dart';
import '../../features/auth/ui/temporary_password_success_screen.dart';
import '../../features/bank_data/di/bank_data_factory.dart';
import '../../features/banking/banking_factory.dart';
import '../../features/business_payers/ui/widgets/create/business_payer_create_feedback_screen.dart';
import '../../features/business_payers/ui/widgets/create/business_payer_create_screen.dart';
import '../../features/business_payers/ui/widgets/create/business_payer_email_screen.dart';
import '../../features/business_payers/ui/widgets/create/business_payer_review_screen.dart';
import '../../features/business_payers/ui/widgets/edit/business_payer_edit_email_screen.dart';
import '../../features/business_payers/ui/widgets/edit/business_payer_edit_screen.dart';
import '../../features/client_flow/client_details/client_details_view_controller.dart';
import '../../features/client_flow/client_flow_factory.dart';
import '../../features/client_flow/edit_client/edit_client_view_controller.dart';
import '../../features/client_flow/select_client/select_client_view_controller.dart';
import '../../features/connection/di/connection_factory.dart';
import '../../features/error/error_screen.dart';
import '../../features/extract/extract_factory.dart';
import '../../features/force_update/force_update_factory.dart';
import '../../features/home/home/widgets/home_loading_error_screen.dart';
import '../../features/home/home_factory.dart';
import '../../features/invoice/ui/widgets/create/invoice_amount_screen.dart';
import '../../features/invoice/ui/widgets/create/invoice_description_screen.dart';
import '../../features/invoice/ui/widgets/create/invoice_issue_date_screen.dart';
import '../../features/invoice/ui/widgets/create/invoice_preview_receive_screen.dart';
import '../../features/invoice/ui/widgets/create/invoice_review_screen.dart';
import '../../features/invoice/ui/widgets/details/invoice_details_screen.dart';
import '../../features/invoice/ui/widgets/duplicate/invoice_duplicate_review_screen.dart';
import '../../features/invoice/ui/widgets/edit/invoice_edit_review_screen.dart';
import '../../features/invoice/ui/widgets/invoice_screen.dart';
import '../../features/menu/menu_factory.dart';
import '../../features/menu/registration_steps/registration_steps_view_controller.dart';
import '../../features/menu/signature/signature_view_controller.dart';
import '../../features/month_closure/month_closure_factory.dart';
import '../../features/monthly_report/monthly_report_factory.dart';
import '../../features/natural_person_payers/ui/widgets/create/natural_perso_payer_feedback_screen.dart';
import '../../features/natural_person_payers/ui/widgets/create/natural_person_payer_address_screen.dart';
import '../../features/natural_person_payers/ui/widgets/create/natural_person_payer_data_screen.dart';
import '../../features/natural_person_payers/ui/widgets/create/natural_person_payer_resume_screen.dart';
import '../../features/natural_person_payers/ui/widgets/edit/natural_person_edit_personal_data_screen.dart';
import '../../features/natural_person_payers/ui/widgets/edit/natural_person_edit_screen.dart';
import '../../features/notifications/notifications_factory.dart';
import '../../features/nps/model/nps_arguments.dart';
import '../../features/nps/nps_factory.dart';
import '../../features/onboarding/models/finished_form_arguments.dart';
import '../../features/onboarding/models/form_arguments.dart';
import '../../features/onboarding/onboarding_factory.dart';
import '../../features/payer/ui/payer_screen.dart';
import '../../features/profile/profile_account_factory.dart';
import '../../features/register_company/di/register_company_factory.dart';
import '../../features/register_company/models/register_arguments.dart';
import '../../features/register_person/di/register_person_factory.dart';
import '../../features/renewal_subscription/renewal_subscription_factory.dart';
import '../../features/scheduling/di/scheduling_factory.dart';
import '../../features/select_bank/di/select_bank_factory.dart';
import '../../features/service_provision_city/service_provision_address_allowed_screen.dart';
import '../../features/service_provision_city/service_provision_city_screen.dart';
import '../../features/services/di/service_factory.dart';
import '../../features/session/session_factory.dart';
import '../../features/splash/ui/splash_screen.dart';
import '../../features/subscription/subscription_factory.dart';
import '../../features/subscription/subscription_view_controller.dart';
import '../../features/taxes/overdue_taxes/overdue_taxes_view_controller.dart';
import '../../features/taxes/taxes_factory.dart';
import '../../features/terms/ui/terms_screen.dart';
import '../../features/v2/onboarding/legal_person/legal_resume/ui/address/select_opening_city/select_address_screen.dart';
import '../../features/v2/onboarding/legal_person/legal_resume/ui/address/select_physical_address_verification_screen.dart';
import '../../features/v2/onboarding/legal_person/legal_resume/ui/legal_resume_screen.dart';
import '../../features/v2/onboarding/natural_person/face_recognition/face_recognition_screen.dart';
import '../../features/v2/onboarding/natural_person/face_recognition/face_recognition_validation_error.dart';
import '../../features/v2/onboarding/natural_person/personal_identification/ui/document_validated_error_screen.dart';
import '../../features/v2/onboarding/natural_person/personal_identification/ui/document_validated_success_screen.dart';
import '../../features/v2/onboarding/natural_person/personal_identification/ui/personal_document_validating_screen.dart';
import '../../features/v2/onboarding/natural_person/personal_identification/ui/personal_identification_screen.dart';
import '../../features/v2/onboarding/natural_person/personal_resume/ui/personal_resume_screen.dart';
import '../../features/v2/onboarding/ui/onboarding_screen.dart';
import '../../features/wallet/models/document_arguments.dart';
import '../../features/wallet/models/wallet_directory_arguments.dart';
import '../../features/wallet/wallet/wallet_view_controller.dart';
import '../../features/wallet/wallet_factory.dart';
import '../../features/welcome/ui/welcome_screen.dart';
import '../../models/client.dart';
import '../../models/date_range.dart';
import '../../models/editable_form_arguments.dart';
import '../../shared/models/myself_model.dart';
import '../../shared/models/servico_model.dart';
import '../../shared/screens/auth/reset-password.dart';
import '../../shared/screens/forms/empresa/empresa_form.dart';
import 'accounting_app_routes.dart';

class MobileRouter {
  MobileRouter._();

  static final navigatorKey = GlobalKey<NavigatorState>();

  static const String initialRoute = '/splash';

  static final removeAllPredicate = ((Route route) => false);

  static final Map<String, WidgetBuilder> routes = {
    //ONBOARDING
    // OnboardingFactory.onboardingRoute: (_) => OnboardingFactory.onboarding(),

    '/splash': (_) => const SplashScreen(),
    '/welcome': (_) => const WelcomeScreen(),
    '/login': (context) => const EmailScreen(),
    '/login/password': (context) => const PasswordScreen(),
    '/forgot-password': (context) {
      final arguments =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

      final email = arguments != null ? arguments['email'] as String? : null;
      return ForgotPasswordScreen(
        email: email,
      );
    },
    '/reset-password/success': (context) {
      final arguments =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

      final email = arguments != null ? arguments['email'] as String? : null;

      return ResetPasswordSuccessScreen(
        email: email,
      );
    },
    '/temporary-password/success': (context) {
      final arguments =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

      final email = arguments != null ? arguments['email'] as String? : null;

      return TemporaryPasswordSuccessScreen(
        email: email,
      );
    },
    '/change-password': (context) {
      final arguments =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      final email = arguments != null ? arguments['email'] as String? : null;
      final session =
          arguments != null ? arguments['session'] as String? : null;
      final temporaryPassword =
          arguments != null ? arguments['temporaryPassword'] as String? : null;
      final isNewPasswordRequired = arguments != null
          ? arguments['isNewPasswordRequired'] as bool?
          : false;

      final otp = arguments != null ? arguments['otp'] as bool? : false;

      return ChangePasswordScreen(
        email: email,
        session: session,
        otp: otp,
        temporaryPassword: temporaryPassword,
        isNewPasswordRequired: isNewPasswordRequired,
      );
    },
    '/change-password/success': (context) {
      final arguments =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      final email = arguments != null ? arguments['email'] as String? : null;
      final session =
          arguments != null ? arguments['session'] as String? : null;
      final otp = arguments != null ? arguments['otp'] as bool? : false;
      final temporaryPassword =
          arguments != null ? arguments['temporaryPassword'] as String? : null;
      final isNewPasswordRequired = arguments != null
          ? arguments['isNewPasswordRequired'] as bool?
          : false;
      final isForgotPasswordLegacy = arguments != null
          ? arguments['isForgotPasswordLegacy'] as bool?
          : false;

      return ChangePasswordSuccessScreen(
        email: email,
        session: session,
        otp: otp,
        temporaryPassword: temporaryPassword,
        isNewPasswordRequired: isNewPasswordRequired,
        isForgotPasswordLegacy: isForgotPasswordLegacy,
      );
    },
    OnboardingFactory.documentSendRoute: (context) {
      final profile = ModalRoute.of(context)?.settings.arguments as Myself;

      return OnboardingFactory.documentSend(profile: profile);
    },

    OnboardingFactory.formRoute: (context) {
      final formArguments =
          ModalRoute.of(context)?.settings.arguments as FormArguments;

      return OnboardingFactory.form(formArguments: formArguments);
    },

    OnboardingFactory.finishedRoute: (context) {
      final arguments =
          ModalRoute.of(context)?.settings.arguments as FinishedFormArguments;

      return OnboardingFactory.finished(arguments: arguments);
    },
    // CONNECTION
    ConnectionFactory.route: (_) => ConnectionFactory.connectionState(),

    //HOME
    HomeFactory.route: (context) => HomeFactory.home(context),
    'home/error': (_) => const HomeLoadingErrorScreen(),

    //SERVICE
    ServiceFactory.serviceListRoute: (context) => ServiceFactory.serviceList(),
    ServiceFactory.serviceTypeRoute: (context) => ServiceFactory.serviceType(),
    ServiceFactory.serviceMedicalDutyRoute: (context) {
      final service = ModalRoute.of(context)?.settings.arguments as Servico;

      return ServiceFactory.serviceMedicalDutyType(service: service);
    },
    ServiceFactory.serviceDescriptionRoute: (context) {
      final service = ModalRoute.of(context)?.settings.arguments as Servico;

      return ServiceFactory.serviceDescription(service: service);
    },
    ServiceFactory.serviceObservationRoute: (context) {
      final arguments = ModalRoute.of(context)?.settings.arguments
          as EditableFormArgument<Servico>;

      return ServiceFactory.serviceObservation(arguments);
    },
    ServiceFactory.servicePriceRoute: (context) {
      final arguments = ModalRoute.of(context)?.settings.arguments
          as EditableFormArgument<Servico>;
      return ServiceFactory.servicePrice(serviceArguments: arguments);
    },
    ServiceFactory.patientRoute: (context) {
      final service = ModalRoute.of(context)?.settings.arguments as Servico;

      return ServiceFactory.patient(service: service);
    },
    ServiceFactory.monthlyServicesRoute: (context) {
      final dateRange = ModalRoute.of(context)?.settings.arguments as DateRange;
      return ServiceFactory.monthlyServices(dateRange);
    },
    ServiceFactory.insuranceRoute: (context) {
      final service = ModalRoute.of(context)?.settings.arguments as Servico;

      return ServiceFactory.insurance(service: service);
    },
    ServiceFactory.selectColorRoute: (context) {
      final service = ModalRoute.of(context)?.settings.arguments
          as EditableFormArgument<Servico>;

      return ServiceFactory.selectColorMedicalDuty(service: service);
    },

    ServiceFactory.serviceReviewRoute: (context) {
      final serviceArguments = ModalRoute.of(context)?.settings.arguments
          as EditableFormArgument<Servico>;

      return ServiceFactory.serviceReview(service: serviceArguments);
    },

    // TAX
    MonthTaxesViewController.route: (_) => TaxesFactory.monthTaxes(),
    OverdueTaxesViewController.route: (_) => TaxesFactory.overdueTaxes(),
    TaxDetailsViewController.route: (context) {
      final id = ModalRoute.of(context)?.settings.arguments as String?;
      return TaxesFactory.taxDetails(id);
    },
    YearTaxesViewController.route: (context) {
      final year = ModalRoute.of(context)?.settings.arguments as DateTime;

      return TaxesFactory.yearTaxes(year: year);
    },
    TaxesFactory.verificationRoute: (context) {
      final id = ModalRoute.of(context)?.settings.arguments as String;

      return TaxesFactory.letsbankVerification(id);
    },
    MonthClosureFactory.route: (context) {
      final id = ModalRoute.of(context)?.settings.arguments as String?;

      return MonthClosureFactory.monthClosure(id);
    },
    //CLIENT
    SelectClientViewController.route: (_) => ClientFlowFactory.selectClient(),

    ClientFlowFactory.selectHospitalRoute: (_) =>
        ClientFlowFactory.selectHospital(),

    ClientDetailsViewController.route: (context) {
      final client = ModalRoute.of(context)?.settings.arguments as Client;

      return ClientFlowFactory.clientDetails(client: client);
    },

    EditClientViewController.route: (context) {
      final client = ModalRoute.of(context)?.settings.arguments as Client;

      return ClientFlowFactory.editClient(client: client);
    },

    //INVOICE
    AccountingAppRoutes.invoice: (_) => const InvoiceScreen(),
    AccountingAppRoutes.invoiceValue: (_) => const InvoiceAmountScreen(),
    AccountingAppRoutes.invoiceDescription: (_) =>
        const InvoiceDescriptionScreen(),
    AccountingAppRoutes.invoiceReview: (_) => const InvoiceReviewScreen(),
    AccountingAppRoutes.invoiceIssueDate: (_) => const InvoiceIssueDateScreen(),
    AccountingAppRoutes.invoiceDetail: (_) => const InvoiceDetailScreen(),
    AccountingAppRoutes.error: (_) => const ErrorScreen(),
    AccountingAppRoutes.invoiceEditReview: (_) =>
        const InvoiceEditReviewScreen(),
    AccountingAppRoutes.invoiceDuplicateReview: (_) =>
        const InvoiceDuplicateReviewScreen(),

    AccountingAppRoutes.invoicePreviewReceive: (_) =>
        const InvoicePreviewReceiveScreen(),

    AccountingAppRoutes.payer: (_) => const PayerScreen(),
    AccountingAppRoutes.businessPayer: (_) => const BusinessPayerCreateScreen(),
    AccountingAppRoutes.businessPayerResume: (_) =>
        const BusinessPayerReviewScreen(),
    AccountingAppRoutes.businessPayerEmail: (_) =>
        const BusinessPayerEmailScreen(),
    AccountingAppRoutes.businessPayerFeedback: (_) =>
        const BusinessPayerCreateFeedbackScreen(),

    AccountingAppRoutes.naturalPersonPayerData: (_) =>
        const NaturalPersonPayerDataScreen(),
    AccountingAppRoutes.naturalPersonPayerAddress: (_) =>
        const NaturalPersonPayerAddressScreen(),
    AccountingAppRoutes.naturalPersonPayerResume: (_) =>
        const PersonalPayerResumeScreen(),
    AccountingAppRoutes.naturalPersonPayerFeedback: (_) =>
        const NaturalPersonPayerCreateFeedbackScreen(),

    AccountingAppRoutes.serviceProvisionCity: (_) =>
        const ServiceProvisionCityScreen(),
    AccountingAppRoutes.serviceProvisionAddressAllowed: (_) =>
        const ServiceProvisionAddressAllowedScreen(),
    AccountingAppRoutes.naturalPersonPayerEdit: (_) =>
        const NaturalPersonEditScreen(),
    AccountingAppRoutes.naturalPersonPayerEditPersonalData: (_) =>
        const NaturalPersonEditPersonalDataScreen(),
    AccountingAppRoutes.updateBusinessPayer: (_) =>
        const BusinessPayerEditScreen(),
    AccountingAppRoutes.businessPayerEditEmail: (_) =>
        const BusinessPayerEditEmailScreen(),
    //SIGNATURE
    SignatureViewController.route: (_) => MenuFactory.signature(),

    RenewalSubscriptionFactory.route: (_) =>
        RenewalSubscriptionFactory.renewalSubscription(),

    //REGISTRATION
    RegistrationStepsViewController.route: (context) =>
        MenuFactory.registrationSteps(),

    //WALLET
    WalletViewController.route: (context) {
      final enterpriseId = ModalRoute.of(context)?.settings.arguments as String;

      return WalletFactory.wallet(enterpriseId: enterpriseId);
    },

    WalletFactory.sendDocumentWalletRoute: (context) {
      final arguments =
          ModalRoute.of(context)?.settings.arguments as DocumentArguments;

      return WalletFactory.sendDocument(arguments: arguments);
    },

    WalletFactory.walletDirectoryRoute: (context) {
      final arguments = ModalRoute.of(context)?.settings.arguments
          as WalletDirectoryArguments;

      return WalletFactory.walletDirectory(arguments: arguments);
    },

    //REPORT
    MonthlyReportFactory.monthlyReportRoute: (_) =>
        MonthlyReportFactory.monthlyReport(),

    MonthlyReportFactory.selectReportRoute: (_) =>
        MonthlyReportFactory.selectReportYear(),

    //SUBSCRIPTION
    SubscriptionViewController.route: (context) {
      final message = ModalRoute.of(context)?.settings.arguments as String?;

      return SubscriptionFactory.subscription(message: message);
    },

    //EXTRACT
    ExtractFactory.route: (_) {
      return ExtractFactory.extract();
    },

    //PROFILE ACCOUNT
    ProfileAccountFactory.route: (_) {
      return ProfileAccountFactory.profileAccount();
    },

    // SCHEDULING
    SchedulingFactory.schedulingHomeRoute: (_) =>
        SchedulingFactory.schedulingHome(),
    SchedulingFactory.schedulingInfoRoute: (_) =>
        SchedulingFactory.schedulingInfo(),
    SchedulingFactory.schedulingDateRoute: (_) =>
        SchedulingFactory.schedulingDate(),
    SchedulingFactory.schedulingDoneRoute: (_) =>
        SchedulingFactory.schedulingDone(),

    //MENU
    MenuFactory.menuRoute: (_) => MenuFactory.menu(),

    // SESSION
    SessionFactory.signInRoute: (_) => SessionFactory.signIn(),

    //FORCE UPDATE
    ForceUpdateFactory.route: (context) => ForceUpdateFactory.forceUpdate(),

    //LEGACY
    ResetPassword.route: (_) => const ResetPassword(),

    CompanyForm.route: (_) => const CompanyForm(),

    //Register physical person
    RegisterPersonFactory.route: (_) =>
        RegisterPersonFactory.registerPhysicalPerson(),

    //Register company
    RegisterCompanyFactory.route: (context) {
      final registerArguments =
          ModalRoute.of(context)?.settings.arguments as RegisterArguments;

      return RegisterCompanyFactory.registerCompany(
          registerArguments: registerArguments);
    },
    //Bank Data
    BankDataFactory.route: (_) => BankDataFactory.bankData(),

    //Select Bank
    SelectBankFactory.route: (_) => SelectBankFactory.selectBank(),

    //NPS
    NpsFactory.route: (context) {
      final npsArguments =
          ModalRoute.of(context)?.settings.arguments as NpsArguments;

      return NpsFactory.nps(npsArguments: npsArguments);
    },

    // Banking Routes
    BankingFactory.listTaxesRoute: (_) => BankingFactory.taxesList(),
    BankingFactory.payTaxesRoute: (_) => BankingFactory.payTaxes(),
    BankingFactory.payTaxesConfirmationRoute: (context) {
      final args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;

      final isMultiple = args['IsMultiple'] as bool;

      return BankingFactory.payTaxesConfirmation(isMultiple);
    },

    BankingFactory.statementDetailsRoute: (context) {
      final statementId = ModalRoute.of(context)?.settings.arguments as String;

      return BankingFactory.statementDetails(statementId);
    },

    BankingFactory.taxDetailRoute: (context) {
      final args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;

      final taxId = args['taxId'] as String;

      return BankingFactory.taxDetail(taxId);
    },
    BankingFactory.transferRequestKeyRoute: (context) {
      final args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;

      final total = args['amount'] as num;
      final pixKey = args['pixKey'] as String?;
      final documentNumber = args['documentNumber'] as String;

      return BankingFactory.transferRequestKey(total, pixKey, documentNumber);
    },
    BankingFactory.transferRequestAmountRoute: (context) =>
        BankingFactory.transferRequestAmount(context),
    BankingFactory.transferRequestConfirmationRoute: (context) {
      final args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;

      final amount = args['amount'] as double;
      final documentNumber = args['documentNumber'] as String;
      final pixKey = args['pixKey'] as String;

      return BankingFactory.transferRequestConfirmation(
          amount, pixKey, documentNumber);
    },
    BankingFactory.transferRequestResponseRoute: (context) {
      final totalValue = ModalRoute.of(context)?.settings.arguments;

      return BankingFactory.transferRequestResponse(totalValue as num);
    },
    BankingFactory.statementsRoute: (_) => BankingFactory.statements(),
    BankingFactory.pixKeyRegistrationRoute: (context) {
      final args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;

      final total = args['total'] as num;
      final pixKey = args['pixKey'] as String;
      final documentNumber = args['documentNumber'] as String;

      return BankingFactory.pixKeyRegistration(total, pixKey, documentNumber);
    },
    NotificationsFactory.notificationsListRoute: (_) =>
        NotificationsFactory.notificationsList(),
    NotificationsFactory.notificationDetailsRoute: (context) {
      final notificationId =
          ModalRoute.of(context)?.settings.arguments as String;

      return NotificationsFactory.notificationDetails(notificationId);
    },
    BankingFactory.onboardingBankingRoute: (_) =>
        BankingFactory.onboardingBanking(),
    BankingFactory.accountDetailsRoute: (_) => BankingFactory.accountDetails(),
    BankingFactory.pixClaimRoute: (_) => BankingFactory.pixClaim(),

    '/onboarding': (_) => const OnboardingScreen(),
    '/onboarding/personal_document': (_) =>
        const PersonalIdentificationScreen(),
    '/onboarding/personal_document/validating': (_) =>
        const PersonalDocumentValidatingScreen(),
    '/onboarding/personal_document/validating/error': (_) =>
        const DocumentValidatedErrorScreen(),
    '/onboarding/personal_document/validating/success': (_) =>
        const DocumentValidatedSuccessScreen(),
    '/onboarding/personal_document/face_recognition': (_) =>
        const FaceRecognitionScreen(),
    '/onboarding/personal_document/face_recognition/error': (_) =>
        const FaceRecognitionValidationError(),
    '/onboarding/personal_document/resume': (_) => const PersonResumeScreen(),
    '/onboarding/legal_person/legal_resume': (_) => const LegalResumeScreen(),
    '/onboarding/legal_person/legal_resume/edit_enterprise_address': (_) =>
        const SelectOpeningCityScreen(),
    '/onboarding/legal_person/legal_resume/edit_enterprise_address/verification':
        (_) => const SelectPhysicalAddressScreenVerification(),
    '/terms': (_) => const TermsScreen(),
  };

  static void redirectToAuthentication() {
    final context = MobileRouter.navigatorKey.currentContext;

    if (context != null) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/login',
        (_) => false,
      );
    }
  }

  static Future<void> asyncRedirectToAuthentication() async {
    final context = MobileRouter.navigatorKey.currentContext;

    if (context == null) return;
    await Navigator.pushReplacementNamed(
      context,
      '/login',
    );
  }

  static void pushNamed(String route, {Object? arguments}) {
    final context = MobileRouter.navigatorKey.currentContext;

    if (context != null) {
      Navigator.pushNamed(context, route, arguments: arguments);
    }
  }

  static void forceUpdate({required bool isRequiredVersion}) {
    final predicate = ModalRoute.withName('/');
    final context = MobileRouter.navigatorKey.currentContext;

    if (context != null) {
      if (isRequiredVersion) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          ForceUpdateFactory.route,
          predicate,
        );
      }
    }
  }
}
