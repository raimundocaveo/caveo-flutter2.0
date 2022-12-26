import 'package:flutter/material.dart';

import '../components/finished.dart';

extension Navigations on State {
  void goToFinishedPage({
    required String message,
    required String title,
    required String iconPath,
    required String labelButton,
    required void Function() onTapButton,
  }) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => Finished(
          title: title,
          message: message,
          iconPath: iconPath,
          onTapButton: onTapButton,
          labelButton: labelButton,
        ),
      ),
    );
  }
}
