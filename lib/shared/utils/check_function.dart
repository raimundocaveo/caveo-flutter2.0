import 'package:provider/provider.dart';

import '../services/auth_service.dart';

class CheckFunctions {
  static Future<bool> checkHasCompany(dynamic context) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    final mySelf = await authService.myself();
    final enterprise = mySelf.enterprises ?? [];

    return enterprise.isNotEmpty;
  }
}
