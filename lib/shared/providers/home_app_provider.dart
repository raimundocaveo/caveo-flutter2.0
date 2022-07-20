import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';

import '../services/auth_service.dart';

class HomeAppProvider extends ChangeNotifier {
  int counterTaxes = -1;

  String urlAvatarImage = '';
  String crmNumber = '';

  void updateCounter() {
    counterTaxes--;
    notifyListeners();
  }

  Future<String> getCounter(context) async {
    if (counterTaxes == -1) {
      final authService = Provider.of<AuthService>(context, listen: false);
      final mySelf = await authService.myself();
      counterTaxes = mySelf.pendingTaxes;
    }
    return counterTaxes.toString();
  }

  Future updateAvatar(String newUrl) async {
    urlAvatarImage = newUrl;
    notifyListeners();
  }

  void updateCrmNumber(String crm) {
    crmNumber = crm;
  }
}
