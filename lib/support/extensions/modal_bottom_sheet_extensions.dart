import 'package:flutter/material.dart';

import '../components/calendar/calendar_view_model.dart';
import '../components/calendar_bottom_sheet.dart';
import '../components/chart_filter.dart';
import '../components/default_bottom_sheet.dart';
import '../components/otp_bottom_sheet.dart';
import '../styles/app_colors.dart';
import '../utils/localize.dart';

extension StateBottomSheetExtension on State {
  void showDefaultBottomSheet(
      {double? height = 380,
      double? svgHeight = 160,
      double buttonFontSize = 14,
      double descriptionFontSize = 14,
      double titleFontSize = 18,
      double actionSpacingTop = 0,
      double actionSpacingBottom = 0,
      String? iconPath,
      String? message,
      String? confirmButtonLabel,
      Color? confirmButtonColor,
      String? cancelButtonLabel,
      bool hasDeleteButton = false,
      bool isDismissible = true,
      required String title,
      void Function()? onTapConfirmButton,
      void Function()? onTapCancelButton,
      void Function()? onComplete}) {
    showModalBottomSheet(
      isDismissible: isDismissible,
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
          buttonFontSize: buttonFontSize,
          descriptionFontSize: descriptionFontSize,
          titleFontSize: titleFontSize,
          svgHeight: svgHeight,
          height: height,
          hasDeleteButton: hasDeleteButton,
          iconPath: iconPath,
          message: message,
          confirmButtonColor: confirmButtonColor,
          cancelButtonLabel: cancelButtonLabel,
          confirmButtonLabel:
              confirmButtonLabel ?? Localize.instance.l10n.confirmInputTitle,
          onTapCancelButton: onTapCancelButton,
          onTapConfirmButton: onTapConfirmButton,
          title: title,
          actionSpacingTop: actionSpacingTop,
          actionSpacingBottom: actionSpacingBottom,
        );
      },
    );
  }

  void showFilterBottomSheet(
      {required Function(DateTime startDate, DateTime endDate) onSelectDate}) {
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

  Future<DateTime?> showCalendarBottomSheet({
    DateTime? firstDay,
    DateTime? lastDay,
  }) {
    final viewModel = CalendarViewModel(
      focusedDay: DateTime.now(),
      selectedDay: DateTime.now(),
      firstDay: firstDay,
      lastDay: lastDay,
    );

    return showModalBottomSheet<DateTime?>(
      isScrollControlled: true,
      constraints: BoxConstraints.loose(const Size(double.infinity, 520)),
      context: context,
      backgroundColor: AppColors.transparent,
      builder: (_) {
        return CalendarBottomSheet(calendarViewModel: viewModel);
      },
    );
  }

  void showOTPBottomSheet({
    double? height = 380,
    double? svgHeight = 160,
    double buttonFontSize = 14,
    double descriptionFontSize = 14,
    double titleFontSize = 18,
    double actionSpacingTop = 0,
    double actionSpacingBottom = 0,
    String? iconPath,
    String? message,
    String? confirmButtonLabel,
    String? cancelButtonLabel,
    bool hasDeleteButton = false,
    bool hasResendButton = false,
    required String title,
    void Function()? onTapConfirmButton,
    void Function()? onTapCancelButton,
    Future<void> Function()? onTapResendButton,
    required int inputLength,
    required Future<void> Function(String code) onComplete,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      enableDrag: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      builder: (_) {
        return OTPBottomSheet(
          height: height,
          title: title,
          inputLength: inputLength,
          onComplete: onComplete,
          iconPath: iconPath,
          buttonFontSize: buttonFontSize,
          titleFontSize: titleFontSize,
          hasDeleteButton: hasDeleteButton,
          hasResendButton: hasResendButton,
          cancelButtonLabel: cancelButtonLabel,
          confirmButtonLabel:
              confirmButtonLabel ?? Localize.instance.l10n.confirmInputTitle,
          onTapCancelButton: onTapCancelButton,
          onTapResendButton: onTapResendButton,
          actionSpacingTop: actionSpacingTop,
          actionSpacingBottom: actionSpacingBottom,
          svgHeight: svgHeight,
        );
      },
    );
  }
}
