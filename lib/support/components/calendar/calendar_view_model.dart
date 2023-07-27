import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../shared/screens/forms/servico/plantao/calendar_controller.dart';
import 'calendar_view.dart';

class CalendarViewModel<T> extends CalendarViewModelProtocol<T> {
  final _controller = CalendarController();

  final Widget? Function(BuildContext context, DateTime day, T data) markerBuilder;
  final Function(DateTime selectedDay, DateTime focusedDay)? onDaySelected;
  final List<T> Function(DateTime date)? calendarEventLoader;

  @override
  DateTime focusedDay;

  @override
  DateTime? selectedDay;

  CalendarViewModel({
    required this.markerBuilder,
    required this.focusedDay,
    this.calendarEventLoader,
    this.selectedDay,
    this.onDaySelected,
  });

  @override
  CalendarController get controller => _controller;

  @override
  List<T> Function(DateTime date)? get eventLoader => calendarEventLoader;

  @override
  void didSelectDay(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(selectedDay, selectedDay)) {
      selectedDay = selectedDay;
      focusedDay = focusedDay;
    }
    onDaySelected?.call(selectedDay, focusedDay);
  }

  @override
  void onPageChanged(focusedDay) {
    focusedDay = focusedDay;
  }

  @override
  Widget? singleMarkerBuilder(BuildContext context, DateTime day, dynamic data) {
    markerBuilder(context, day, data);
  }
}
