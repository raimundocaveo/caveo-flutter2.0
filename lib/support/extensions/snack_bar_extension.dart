import 'package:flutter/material.dart';

extension SnackBarExtension on State {
  void showSnackBar(Widget widget) {
    final snackBar = SnackBar(
      content: widget,
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
