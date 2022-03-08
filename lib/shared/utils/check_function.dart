import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../screens/auth/login.dart';
import '../services/auth_service.dart';

class CheckFunctions {


  static Future<bool> checkHasCompany(context) async {
    AuthService authService = Provider.of<AuthService>(context, listen: false);
    final mySelf = await authService.myself();
    return (mySelf?.empresa?.nome != null);
  }

  static Future<void> logoutUserIfNotAuthenticated(context) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    final auth = await authService.isAuthenticated();
    if (!auth) {
      await authService.logout();
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Login()), (r) => false);
    }
  }
}
