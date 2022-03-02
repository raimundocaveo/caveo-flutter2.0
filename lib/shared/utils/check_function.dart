import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../screens/auth/login.dart';
import '../services/auth_service.dart';

class CheckFunctions {


  static Future<bool> checkhasEmpresa(context) async {
    AuthService authService;
    authService = Provider.of<AuthService>(context, listen: false);
    var mySelf = await authService.myself();
    return (mySelf?.empresa?.nome != null);
  }

  static Future<void> checkSession(context) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    final auth = await authService.isAuthenticated();
    if (!auth) {
      await authService.logout();
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Login()), (r) => false);
    }
  }
}
