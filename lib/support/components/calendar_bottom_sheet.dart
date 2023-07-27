import 'package:flutter/material.dart';

import '../../shared/components/rounded_button.dart';
import '../styles/app_colors.dart';
import '../styles/decorations/box_decorations.dart';
import 'calendar/dafault_calendar_view.dart';

class CalendarBottomSheet extends StatelessWidget {
  final CalendarViewModelProtocol calendarViewModel;
  const CalendarBottomSheet({super.key, required this.calendarViewModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecorationApp.containerTopRounded,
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
                    label: 'Cancelar',
                    flatColor: AppColors.white,
                    flatTextColor: AppColors.grey,
                    flatBorderColor: AppColors.grey,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: RoundedButton(
                    label: 'Escolher',
                    onPressed: () => Navigator.of(context).pop(calendarViewModel.selectedDay),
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
