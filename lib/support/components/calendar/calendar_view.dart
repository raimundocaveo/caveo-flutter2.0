import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../shared/screens/forms/servico/plantao/calendar_controller.dart';
import '../../styles/app_colors.dart';
import '../../styles/app_fonts.dart';

abstract class CalendarViewModelProtocol<T> {
  CalendarController get controller;
  DateTime? get selectedDay;
  DateTime get focusedDay;

  List<T> Function(DateTime date)? get eventLoader;

  Widget? singleMarkerBuilder(BuildContext context, DateTime day, T data);
  void didSelectDay(DateTime selectedDay, DateTime focusedDay);
  void onPageChanged(focusedDay);
}

class Calendar<T> extends StatelessWidget {
  final CalendarViewModelProtocol<T> viewModel;
  // final CalendarController controller = CalendarController();
  // final List<T> Function(DateTime)? eventLoader;
  // final Widget? Function(BuildContext context, DateTime day, T data) calendarDayBuilder;
  // final void Function(DateTime, DateTime)? onDaySelected;
  // final void Function(DateTime)? onPageChanged;

  // DateTime? selectedDay;
  // DateTime focusedDay;

  const Calendar({super.key, required this.viewModel
      // required this.selectedDay,
      // required this.focusedDay,
      // required this.calendarDayBuilder,
      // this.eventLoader,
      // this.onDaySelected,
      // this.onPageChanged,
      });

  @override
  Widget build(BuildContext context) {
    return TableCalendar<T>(
      rowHeight: 44,
      firstDay: viewModel.controller.kFirstDay,
      lastDay: viewModel.controller.kLastDay,
      focusedDay: viewModel.focusedDay,
      selectedDayPredicate: (day) => isSameDay(viewModel.selectedDay, day),
      locale: 'pt_BR',
      eventLoader: viewModel.eventLoader,
      startingDayOfWeek: StartingDayOfWeek.monday,
      calendarBuilders: CalendarBuilders(singleMarkerBuilder: viewModel.singleMarkerBuilder),
      onDaySelected: viewModel.didSelectDay,
      onPageChanged: viewModel.onPageChanged,
      calendarStyle: CalendarStyle(
        defaultTextStyle: AppFonts.golosTextRegular(14, AppColors.grey),
        todayTextStyle: AppFonts.golosTextRegular(14, AppColors.blue),
        weekendTextStyle: AppFonts.golosTextRegular(14, AppColors.grey),
        outsideTextStyle: AppFonts.golosTextRegular(14, AppColors.lightGrey80),
        disabledTextStyle: AppFonts.golosTextRegular(14, AppColors.white),
        weekNumberTextStyle: AppFonts.golosTextRegular(14, AppColors.white),
        selectedTextStyle: AppFonts.golosTextRegular(14, AppColors.white),
        todayDecoration: BoxDecoration(
          color: AppColors.blue.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        selectedDecoration: const BoxDecoration(
          color: AppColors.baseBlue01,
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
      ),
    );
  }
}
