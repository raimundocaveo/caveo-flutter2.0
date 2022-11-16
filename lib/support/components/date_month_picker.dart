import 'package:flutter/material.dart';

import '../extensions/date_time_formatter.dart';
import '../extensions/string_formatter.dart';
import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class DateMonthPicker extends StatefulWidget {
  final void Function(DateTime date)? onTap;

  const DateMonthPicker({super.key, this.onTap});

  @override
  State<DateMonthPicker> createState() => _DateMonthPickerState();
}

class _DateMonthPickerState extends State<DateMonthPicker> {
  DateTime date = DateTime.now();
  late final monthIndexCurrent = date.month;

  Color _selectMonthColor(int month) {
    if (month == monthIndexCurrent) return Colors.white;
    return ApplicationColors.darkGray;
  }

  Color _selectButtonColor(int month) {
    if (month == monthIndexCurrent) return Colors.blue;
    return ApplicationColors.waterGray;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: SizedBox(
        width: 250,
        height: 280,
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    setState(() => date = DateTime(date.year - 1, date.month));
                  },
                  child: const Icon(Icons.arrow_back_ios),
                ),
                Text(
                  date.year.toString(),
                  style: ApplicationTypography.poppinsRegularDarkGray(20),
                ),
                InkWell(
                  onTap: () {
                    setState(() => date = DateTime(date.year + 1, date.month));
                  },
                  child: const Icon(Icons.arrow_forward_ios_outlined),
                ),
              ],
            ),
            const Divider(height: 3.0),
            const SizedBox(height: 10),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 10,
              runSpacing: 10,
              children: getMonthWidgets(),
            ),
          ],
        ),
      ),
    );
  }

  String getMonth(int month) {
    final newDate = DateTime(date.year, month, date.day);
    return newDate.monthName();
  }

  List<Widget> getMonthWidgets() {
    final months = <Widget>[];

    for (var i = 1; i <= 12; i++) {
      months.add(cardMonth(getMonth(i).capitalized(), i));
    }
    return months;
  }

  Widget cardMonth(String name, int index) {
    return TextButton(
      style: TextButton.styleFrom(
        backgroundColor: _selectButtonColor(index),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      onPressed: () {
        date = DateTime(date.year, index);
        widget.onTap!(date);
      },
      child: Text(
        name,
        style: ApplicationTypography.poppinsRegular(12, _selectMonthColor(index)),
      ),
    );
  }
}
