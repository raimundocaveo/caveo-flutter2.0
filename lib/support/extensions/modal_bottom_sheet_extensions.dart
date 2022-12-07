import 'package:flutter/material.dart';

import '../components/chart_filter.dart';
import '../components/default_bottom_sheet.dart';

extension StateBottomSheetExtension on State {
  void showDefaultBottomSheet({
    bool hasDeleteButton = false,
    String? iconPath,
    void Function()? onTapConfirmButton,
    required String title,
    required String message,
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
        });
  }

  void showFilterBottomSheet({
    required Function(int index) onTap,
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
        return ChartFilter(
          onTapList: onTap,
        );
      },
    );
  }
}
