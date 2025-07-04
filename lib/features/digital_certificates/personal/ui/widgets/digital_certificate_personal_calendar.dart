import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../../design-system/tokens.dart';

class DigitalCertificatePersonalCalendar extends StatefulWidget {
  final List<DateTime> forbiddenDates;
  final DateTime? selectedDate;
  final Function(DateTime) onDateSelected;

  const DigitalCertificatePersonalCalendar({
    super.key,
    this.forbiddenDates = const [],
    this.selectedDate,
    required this.onDateSelected,
  });

  @override
  State<DigitalCertificatePersonalCalendar> createState() => _DigitalCertificatePersonalCalendarState();
}

class _DigitalCertificatePersonalCalendarState extends State<DigitalCertificatePersonalCalendar> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  
  late final Set<String> _forbiddenDateSet;

  @override
  void initState() {
    super.initState();
    _forbiddenDateSet = widget.forbiddenDates.map((d) => _formatDate(d)).toSet();
    _selectedDay = widget.selectedDate;
  }

  bool _isDateEnabled(DateTime day) {
    final isWeekday = day.weekday >= DateTime.monday && day.weekday <= DateTime.friday;
    final isForbidden = _forbiddenDateSet.contains(_formatDate(day));
    return isWeekday && !isForbidden;
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
  
  final TextStyle _defaultTextStyle = Tokens.typography.paragraph01Regular.copyWith(
    color: Tokens.colors.neutralDark.s500,
  );

  final TextStyle _selectedTextStyle = Tokens.typography.paragraph01Regular.copyWith(
    color: Colors.white,
  );

  final TextStyle _todayTextStyle = Tokens.typography.paragraph01Regular.copyWith(
    color: Tokens.colors.brandGreen.s500,
  );

  final BoxDecoration _selectedDecoration = BoxDecoration(
    color: Tokens.colors.brandGreen.s500,
    shape: BoxShape.circle,
  );

  final BoxDecoration _todayDecoration = BoxDecoration(
    shape: BoxShape.circle,
    border: Border.all(
      color: Tokens.colors.brandGreen.s500,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.lightBackground.s500,
        borderRadius: BorderRadius.circular(Tokens.borderRadius.r12),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: Tokens.spacing.s12,
        vertical: Tokens.spacing.s16,
      ),
      child: TableCalendar(
        locale: 'pt_BR',
        firstDay: DateTime.utc(2020, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: _focusedDay,
        selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
        onDaySelected: (selectedDay, focusedDay) {
          if (_isDateEnabled(selectedDay)) {
            setState(() {
              _selectedDay = selectedDay;
              _focusedDay = focusedDay;
              widget.onDateSelected(selectedDay);
            });
          }
        },
        enabledDayPredicate: _isDateEnabled,
        calendarStyle: CalendarStyle(
          selectedDecoration: _selectedDecoration,
          selectedTextStyle: _selectedTextStyle,
          todayDecoration: _todayDecoration,
          todayTextStyle: _todayTextStyle,
          defaultTextStyle: _defaultTextStyle,
          weekendTextStyle: _defaultTextStyle,
          disabledTextStyle: _defaultTextStyle.copyWith(
            color: Tokens.colors.neutralDark.s500.withOpacity(0.3),
          ),
          outsideDaysVisible: false,
          cellMargin: EdgeInsets.only(top: Tokens.spacing.s16),
        ),
        headerStyle: HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
          leftChevronMargin: EdgeInsets.zero,
          rightChevronMargin: EdgeInsets.zero,
          leftChevronPadding: EdgeInsets.zero,
          rightChevronPadding: EdgeInsets.zero,
          titleTextStyle: Tokens.typography.heading02Medium.copyWith(
            color: Tokens.colors.neutralDark.s500,
          ),
          leftChevronIcon: Icon(
            Icons.chevron_left,
            color: Tokens.colors.neutralDark.s500,
            size: 24,
          ),
          rightChevronIcon: Icon(
            Icons.chevron_right,
            color: Tokens.colors.neutralDark.s500,
            size: 24,
          ),
        ),
        daysOfWeekStyle: DaysOfWeekStyle(
          weekdayStyle: _defaultTextStyle,
          weekendStyle: _defaultTextStyle,
          dowTextFormatter: (date, locale) {
            final day = DateFormat('EEEE', locale).format(date);
            return day.substring(0, 1).toUpperCase();
          },
        ),
        
      ),
    );
  }
}
