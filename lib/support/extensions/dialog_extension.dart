import 'package:flutter/material.dart';

import '../components/default_dialog.dart';
import '../utils/subscription_manage.dart';

extension StateDialogExtension on State {
  void showDefaultDialog({
    required String content,
    required String headTitle,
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

extension StaticDialog on SubscriptionManage {
  static void show({
    required String headTitle,
    required String content,
    required BuildContext context,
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

extension StaticDialog on SubscriptionManage {
  static void show({
    String headTitle,
    String content,
    BuildContext context,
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
