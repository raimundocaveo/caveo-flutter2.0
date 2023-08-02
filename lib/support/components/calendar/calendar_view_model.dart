import 'package:flutter/material.dart';

import '../../../shared/screens/forms/servico/plantao/calendar_controller.dart';
import 'dafault_calendar_view.dart';

class CalendarViewModel<T> extends CalendarViewModelProtocol<T> {
  late final CalendarController _controller;
  final DateTime? firstDay;
  final DateTime? lastDay;

  final void Function(DateTime selectedDay, DateTime focusedDay)? onDaySelected;
  final Widget? Function(BuildContext context, DateTime day, T data)? markerBuilder;
  final List<T> Function(DateTime date)? calendarEventLoader;

  @override
  DateTime focusedDay;

  @override
  DateTime? selectedDay;

  CalendarViewModel({
    required this.focusedDay,
    this.firstDay,
    this.lastDay,
    this.markerBuilder,
    this.calendarEventLoader,
    this.selectedDay,
    this.onDaySelected,
  }) {
    _controller = CalendarController(firstDay: firstDay, lastDay: lastDay);
  }

  @override
  CalendarController get controller => _controller;

  @override
  List<T> Function(DateTime date)? get eventLoader => calendarEventLoader;

  @override
  void didTapSelectDay(DateTime selectedDay, DateTime focusedDay) {
    this.selectedDay = selectedDay;
    this.focusedDay = selectedDay;

    onDaySelected?.call(selectedDay, focusedDay);
    notifyListeners();
  }

  @override
  void onPageChanged(focusedDay) {
    focusedDay = focusedDay;
  }

  @override
  Widget? Function(BuildContext context, DateTime day, T data)? get singleMarkerBuilder => markerBuilder;
}
