import 'dart:convert';

import 'package:flutter/widgets.dart';

import '../../features/billing/billing_month/billing_month_view_controller.dart';
import '../../features/billing/blling_month_factory.dart';
import '../../features/menu/menu_factory.dart';
import '../../features/menu/registration_steps/registration_steps_view_controller.dart';
import '../../features/splash/splash_factory.dart';
import '../../features/taxes/taxes_factory.dart';
import '../../features/wallet/wallet/wallet_view_controller.dart';
import '../../features/wallet/wallet_factory.dart';
import '../../models/tax.dart';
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
    YearTaxesViewController.route: (context) {
      final year = ModalRoute.of(context).settings.arguments as DateTime;

      return TaxesFactory.yearTaxes(year: year);
    },
    WalletViewController.route: (context) {
      final driveUrl = ModalRoute.of(context).settings.arguments as String;

      return WalletFactory.wallet(driveUrl);
    },
    TaxDetailsViewController.route: (context) {
      final tax = ModalRoute.of(context).settings.arguments as Tax;

      return TaxesFactory.taxDetails(tax);
    },

    RegistrationStepsViewController.route: (context) {
      final pdfUrl = ModalRoute.of(context).settings.arguments as String;

      return MenuFactory.registrationSteps(url: pdfUrl);
    },

    BillingMonthViewController.route: (context) {
      final url = ModalRoute.of(context).settings.arguments as String;

      return BillingMonthFactory.billing(url: url);
    },

    // TODO(Tiburcio): Refactor legacy routes
    '/menu': (_) => const ProfilePage(),
    '/home': (_) => const MainView(),
    '/servico': (context) {
      final serviceJson = ModalRoute.of(context).settings.arguments as String;
      final service = Servico.fromJson(jsonDecode(serviceJson));

      return ServicoReview(servico: service, enableEdit: true, enableSubmit: true);
    },
  };
}
