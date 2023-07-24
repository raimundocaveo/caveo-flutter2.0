import 'package:flutter/material.dart';

import '../components/chart_filter.dart';
import '../components/default_bottom_sheet.dart';
import '../utils/localize.dart';

extension StateBottomSheetExtension on State {
  void showDefaultBottomSheet({
    double? height,
    double? fontSizeButton,
    double? fontSizeText,
    double? fontSizeTitle,
    String? iconPath,
    String? message,
    String? confirmButtonLabel,
    String? cancelButtonLabel,
    bool hasDeleteButton = false,
    required String title,
    void Function()? onTapConfirmButton,
    required void Function() onTapCancelButton,
  }) {
    showModalBottomSheet(
      context: context,
      enableDrag: false,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      builder: (_) {
        return DefaultBottomSheet(
          fontSizeButton: fontSizeButton,
          fontSizeText: fontSizeText,
          fontSizeTitle: fontSizeTitle,
          height: height,
          hasDeleteButton: hasDeleteButton,
          iconPath: iconPath,
          message: message ?? '',
          cancelButtonLabel: cancelButtonLabel,
          confirmButtonLabel: confirmButtonLabel ?? Localize.instance.l10n.confirmInputTitle,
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
