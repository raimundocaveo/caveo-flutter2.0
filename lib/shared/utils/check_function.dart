import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/home_app_provider.dart';
import '../screens/auth/login.dart';
import '../screens/bank/bank_view.dart';
import '../services/analytics_service.dart';
import '../services/auth_service.dart';
import '../services/bank_data_service.dart';

class CheckFunctions {
  static Future<bool> checkHasCompany(context) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    final mySelf = await authService.myself();

    return mySelf?.enterprises?.isNotEmpty ?? false;
  }

  static Future<void> logoutUserIfNotAuthenticated(context) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    final analyticsService = Provider.of<AnalyticsService>(context, listen: false);
    final homeAppProvider = Provider.of<HomeAppProvider>(context, listen: false);

    final auth = await authService.isAuthenticated();
    if (!auth) {
      await authService.logout();
      analyticsService.clearCache();
      homeAppProvider.resetTaxesCounter();
      await Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const Login()), (r) => false);
    }
  }

  static Future<void> bankInitialRegister(context) async {
    final serviceBankData = Provider.of<BankDataService>(context, listen: false);
    final List result = await serviceBankData.fetchAllBanksAccounts();
    if (result.isEmpty) {
      await Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const BankView(
            firstRegister: true,
          ),
        ),
      );
    }
  }
}
