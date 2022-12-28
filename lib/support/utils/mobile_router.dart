import 'dart:convert';

import 'package:flutter/widgets.dart';

import '../../features/billing/billing_month/billing_month_view_controller.dart';
import '../../features/billing/blling_month_factory.dart';
import '../../features/client_flow/client_details/client_details_view_controller.dart';
import '../../features/client_flow/client_flow_factory.dart';
import '../../features/client_flow/edit_client/edit_client_view_controller.dart';
import '../../features/client_flow/select_client/select_client_view_controller.dart';
import '../../features/extract/extract_factory.dart';
import '../../features/invoice/billing_date/invoice_date_view_controller.dart';
import '../../features/invoice/invoice_factory.dart';
import '../../features/invoice/models/args_invoice_date.dart';
import '../../features/menu/menu_factory.dart';
import '../../features/menu/registration_steps/registration_steps_view_controller.dart';
import '../../features/menu/signature/signature_view_controller.dart';
import '../../features/month_closure/month_closure_factory.dart';
import '../../features/monthly_report/monthly_report_factory.dart';
import '../../features/onboarding/onboarding_factory.dart';
import '../../features/splash/splash_factory.dart';
import '../../features/subscription/subscription_factory.dart';
import '../../features/subscription/subscription_view_controller.dart';
import '../../features/taxes/taxes_factory.dart';
import '../../features/wallet/wallet/wallet_view_controller.dart';
import '../../features/wallet/wallet_factory.dart';
import '../../shared/models/cliente_model.dart';
import '../../shared/models/myself_model.dart';
import '../../shared/models/servico_model.dart';
import '../../shared/screens/forms/servico/servico_review.dart';
import '../../shared/screens/home/main_view.dart';
import '../../shared/screens/menu/profile_page.dart';

class MobileRouter {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static const String initialRoute = SplashViewController.route;

  static final Map<String, WidgetBuilder> routes = {
    SplashViewController.route: (_) => SplashFactory.splash(),
    MonthTaxesViewController.route: (_) => TaxesFactory.monthTaxes(),
    SignatureViewController.route: (_) => MenuFactory.signature(),
    SelectClientViewController.route: (_) => ClientFlowFactory.selectClient(),
    RegistrationStepsViewController.route: (context) => MenuFactory.registrationSteps(),

    YearTaxesViewController.route: (context) {
      final year = ModalRoute.of(context)?.settings.arguments as DateTime;

      return TaxesFactory.yearTaxes(year: year);
    },

    WalletViewController.route: (context) {
      final driveUrl = ModalRoute.of(context)?.settings.arguments as String;

      return WalletFactory.wallet(driveUrl);
    },

    TaxDetailsViewController.route: (context) {
      final id = ModalRoute.of(context)?.settings.arguments as String;

      return TaxesFactory.taxDetails(id);
    },

    BillingMonthViewController.route: (context) {
      final url = ModalRoute.of(context)?.settings.arguments as String;

      return BillingMonthFactory.billing(url: url);
    },

    InvoiceDateViewController.route: (context) {
      final args = ModalRoute.of(context)?.settings.arguments as ArgumentsInvoiceDate;

      return InvoiceFactory.selectBillingDate(argumentsInvoiceDate: args);
    },

    SubscriptionViewController.route: (context) {
      final message = ModalRoute.of(context)?.settings.arguments as String?;

      return SubscriptionFactory.subscription(message: message);
    },

    ClientDetailsViewController.route: (context) {
      final client = ModalRoute.of(context)?.settings.arguments as Cliente;

      return ClientFlowFactory.clientDetails(client: client);
    },

    EditClientViewController.route: (context) {
      final client = ModalRoute.of(context)?.settings.arguments as Cliente;

      return ClientFlowFactory.editClient(client: client);
    },

    MonthlyReportFactory.route: (context) {
      return MonthlyReportFactory.monthlyReport();
    },

    TaxesFactory.verificationRoute: (context) {
      final id = ModalRoute.of(context)?.settings.arguments as String;

      return TaxesFactory.letsbankVerification(id);
    },

    MonthClosureFactory.route: (context) {
      final id = ModalRoute.of(context)?.settings.arguments as String?;

      return MonthClosureFactory.monthClosure(id);
    },

    ExtractFactory.route: (_) {
      return ExtractFactory.extract();
    },

    // TODO(Tiburcio): Refactor legacy routes
    '/menu': (context) {
      final data = ModalRoute.of(context)?.settings.arguments as Future<Myself>;

      return ProfilePage(data: data);
    },

    OnboardingFactory.onboardingRoute: (_) => OnboardingFactory.onboarding(),

    '/home': (_) => const MainView(),

    '/servico': (context) {
      final serviceJson = ModalRoute.of(context)?.settings.arguments as String?;
      final service = Servico.fromJson(jsonDecode(serviceJson ?? ''));

      return ServicoReview(servico: service, enableEdit: true, enableSubmit: true);
    },
  };
}
