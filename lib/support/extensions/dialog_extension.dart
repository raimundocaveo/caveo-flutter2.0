import 'package:flutter/material.dart';

import '../components/default_dialog.dart';

extension StateDialogExtension on State {
  void showDefaultDialog({
    String content,
    @required String headTitle,
  }) {
    showDialog(
      context: context,
      builder: (_) {
        return DefaultDialog(
          headTitle: headTitle,
          content: content,
        );
      },
    );
  }
}
