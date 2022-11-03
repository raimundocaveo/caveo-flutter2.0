import 'package:flutter/material.dart';

import '../components/default_bottom_sheet.dart';

extension StateBottomSheetExtension on State {
  void showDefaultBottomSheet({
    bool hasDeleteButton = false,
    required String iconPath,
    required String title,
    required String message,
    required void Function() onTapConfirmButton,
    required void Function() onTapCancelButton,
  }) {
    showModalBottomSheet(
      context: context,
      enableDrag: false,
      isDismissible: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      builder: (_) {
        return DefaultBottomSheet(
          hasDeleteButton: hasDeleteButton,
          iconPath: iconPath,
          message: message,
          onTapCancelButton: onTapCancelButton,
          onTapConfirmButton: onTapConfirmButton,
          title: title,
        );
      },
    );
  }
}
