import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';

import '../services/auth_service.dart';

class HomeAppProvider extends ChangeNotifier {

  void updateCounter()  {
    notifyListeners();
  }

  Future<String> getCounter(context) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    final mySelf = await authService.myself(force: true);

    return  mySelf.contadorTributosPendentes;
  }
}
