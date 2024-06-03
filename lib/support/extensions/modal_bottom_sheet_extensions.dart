import 'package:flutter/material.dart';

import '../../features/nps/nps_factory.dart';
import '../components/calendar/calendar_view_model.dart';
import '../components/calendar_bottom_sheet.dart';
import '../components/chart_filter.dart';
import '../components/default_bottom_sheet.dart';
import '../styles/app_colors.dart';
import '../utils/constants.dart';
import '../utils/localize.dart';

extension StateBottomSheetExtension on State {
  void showDefaultBottomSheet({
    double? height = 380,
    double? svgHeight = 160,
    double buttonFontSize = 14,
    double descriptionFontSize = 14,
    double titleFontSize = 18,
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
          buttonFontSize: buttonFontSize,
          descriptionFontSize: descriptionFontSize,
          titleFontSize: titleFontSize,
          svgHeight: svgHeight,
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
      constraints: BoxConstraints.loose(const Size(double.infinity, 400)),
      context: context,
      backgroundColor: AppColors.transparent,
      builder: (_) {
        return CalendarBottomSheet(calendarViewModel: viewModel);
      },
    );
  }

  void showNpsDialog() {
    final l10n = Localize.instance.l10n;

    showDefaultBottomSheet(
      height: 530,
      svgHeight: 208,
      iconPath: Constants.imgEvaluatePath,
      title: l10n.alertNpsEvaluateTitleLabel,
      message: l10n.alertNpsEvaluateDescriptionLabel,
      confirmButtonLabel: l10n.alertNpsEvaluateInputTitle,
      cancelButtonLabel: l10n.alertNpsRefuseEvaluateInputTitle,
      onTapConfirmButton: () {
        Navigator.of(context).pop();
        Navigator.pushNamed(context, NpsFactory.route);
      },
      onTapCancelButton: () {
        Navigator.of(context).pop();
      },
    );
  }
}
