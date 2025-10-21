import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../design-system/tokens.dart';
import '../../../shared/screens/forms/servico/plantao/calendar_controller.dart';
import '../../styles/app_colors.dart';
import '../../styles/app_fonts.dart';

abstract class CalendarViewModelProtocol<T> with ChangeNotifier {
  CalendarController get controller;
  DateTime? get selectedDay;
  DateTime get focusedDay;

  List<T> Function(DateTime date)? get eventLoader;
  Widget? Function(BuildContext context, DateTime day, T data)?
  get singleMarkerBuilder;

  void didTapSelectDay(DateTime selectedDay, DateTime focusedDay);
  void onPageChanged(DateTime focusedDay);
}

class DefaultCalendar<T> extends StatelessWidget {
  final CalendarViewModelProtocol<T> viewModel;

  const DefaultCalendar({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return AnimatedBuilder(
      animation: viewModel,
      builder: (_, _) {
        return TableCalendar<T>(
          rowHeight: 44,
          rangeStartDay: viewModel.controller.kFirstDay,
          firstDay: viewModel.controller.kFirstDay,
          lastDay: viewModel.controller.kLastDay,
          focusedDay: viewModel.focusedDay,
          selectedDayPredicate: (day) => isSameDay(viewModel.selectedDay, day),
          locale: locale.toString(),
          eventLoader: viewModel.eventLoader,
          startingDayOfWeek: StartingDayOfWeek.monday,
          calendarBuilders: CalendarBuilders(
            singleMarkerBuilder: viewModel.singleMarkerBuilder,
            disabledBuilder: _disabledDateBuilder,
          ),
          onDaySelected: viewModel.didTapSelectDay,
          onPageChanged: viewModel.onPageChanged,
          calendarStyle: CalendarStyle(
            defaultTextStyle: AppFonts.golosTextRegular(14, AppColors.grey),
            todayTextStyle: AppFonts.golosTextRegular(14, AppColors.blue),
            weekendTextStyle: AppFonts.golosTextRegular(14, AppColors.grey),
            outsideTextStyle: AppFonts.golosTextRegular(
              14,
              AppColors.lightGrey80,
            ),
            disabledTextStyle: AppFonts.golosTextRegular(14, AppColors.white),
            weekNumberTextStyle: AppFonts.golosTextRegular(14, AppColors.white),
            selectedTextStyle: AppFonts.golosTextRegular(14, AppColors.white),
            todayDecoration: BoxDecoration(
              color: AppColors.blue.withAlpha(25),
              shape: BoxShape.circle,
            ),
            selectedDecoration: BoxDecoration(
              color: Tokens.colors.brand.s700,
              shape: BoxShape.circle,
            ),
          ),
          daysOfWeekStyle: DaysOfWeekStyle(
            weekdayStyle: AppFonts.golosTextMedium(14, AppColors.grey02),
            weekendStyle: AppFonts.golosTextMedium(14, AppColors.grey02),
          ),
          headerStyle: HeaderStyle(
            titleTextStyle: AppFonts.golosTextMedium(16, AppColors.grey01),
            titleCentered: true,
            formatButtonVisible: false,
            leftChevronIcon: Icon(
              Icons.chevron_left,
              color: Tokens.colors.neutralLight.s600,
            ),
            rightChevronIcon: Icon(
              Icons.chevron_right,
              color: Tokens.colors.neutralLight.s600,
            ),
          ),
        );
      },
    );
  }

  Widget _disabledDateBuilder(
    BuildContext context,
    DateTime date,
    DateTime focusedDay,
  ) {
    return Center(
      child: Text(
        date.day.toString(),
        style: AppFonts.golosTextRegular(14, AppColors.lightGrey80),
      ),
    );
  }
}
