import 'package:flutter/material.dart';

import '../components/chart_filter.dart';
import '../components/default_bottom_sheet.dart';
import '../utils/localize.dart';

extension StateBottomSheetExtension on State {
  void showDefaultBottomSheet({
    String? iconPath,
    String? confirmButtonLabel,
    String? cancelButtonLabel,
    bool hasDeleteButton = false,
    void Function()? onTapConfirmButton,
    required String title,
    String? message,
    required void Function() onTapCancelButton,
  }) {
    showModalBottomSheet(
      context: context,
      enableDrag: false,
      isDismissible: true,
      constraints: const BoxConstraints(minHeight: 1000),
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
          message: message ?? '',
          cancelButtonLabel: cancelButtonLabel,
          confirmButtonLabel: confirmButtonLabel ?? Localize.instance.l10n.confirm,
          onTapCancelButton: onTapCancelButton,
          onTapConfirmButton: onTapConfirmButton,
          title: title,
        );
      },
    );
  }

  void showFilterBottomSheet({required Function(DateTime startDate, DateTime endDate) onSelectDate}) {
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
          onSelectDate: onSelectDate,
        );
      },
    );
  }
}
