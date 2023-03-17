import 'package:flutter/material.dart';

import '../../features/onboarding/form/form_view_controller.dart';
import '../components/default_dialog.dart';
import '../components/loading_dialog.dart';
import '../components/source_file_dialog.dart';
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

  void showLoadingDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return const LoadingDialog();
      },
    );
  }

  void showSourceFileDialog({required void Function(FileSource source) onTapSource}) {
    showDialog(
      context: context,
      builder: (_) {
        return SourceFileDialog(onTap: onTapSource);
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
