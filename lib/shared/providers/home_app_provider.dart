import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';

import '../services/auth_service.dart';

class HomeAppProvider extends ChangeNotifier {
  int _counterTaxes = 0;

  String urlAvatarImage = '';
  String crmNumber = '';

  void updateCounter() {
    _counterTaxes--;
    notifyListeners();
  }

  Future<int> getCounter(context) async {
    if (_counterTaxes == 0) {
      final authService = Provider.of<AuthService>(context, listen: false);
      final mySelf = await authService.myself();
      _counterTaxes = mySelf.pendingTaxes ?? 1;
    }

    return _counterTaxes;
  }

  Future updateAvatar(String newUrl) async {
    urlAvatarImage = newUrl;
    notifyListeners();
  }

  void resetTaxesCounter() {
    _counterTaxes = 0;
  }

  void updateCrmNumber(String crm) {
    crmNumber = crm;
  }
}
