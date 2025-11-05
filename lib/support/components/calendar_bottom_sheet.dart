import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../shared/components/rounded_button.dart';
import '../styles/app_colors.dart';
import '../styles/decorations/box_decorations.dart';
import '../utils/localize.dart';
import 'calendar/dafault_calendar_view.dart';

class CalendarBottomSheet extends StatelessWidget {
  final CalendarViewModelProtocol calendarViewModel;
  const CalendarBottomSheet({super.key, required this.calendarViewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    return Container(
      decoration: BoxDecorationApp.containerTopRounded,
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          DefaultCalendar(viewModel: calendarViewModel),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: RoundedButton(
                    label: l10n.cancelInputTitle,
                    flatColor: AppColors.white,
                    flatTextColor: AppColors.grey,
                    flatBorderColor: AppColors.grey,
                    onPressed: () => context.pop(),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: RoundedButton(
                    label: l10n.alertPickDateInputTitle,
                    onPressed: () => Navigator.of(context)
                        .pop(calendarViewModel.selectedDay),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
