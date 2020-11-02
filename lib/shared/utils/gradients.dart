import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CaveoGradients {
  static BoxDecoration baseGradient(BuildContext context) {
    return BoxDecoration(
        gradient: LinearGradient(
      begin: Alignment.bottomLeft,
      end: Alignment.topRight,
      colors: [Theme.of(context).primaryColor, Theme.of(context).accentColor],
    ));
  }
}
