import 'package:flutter/material.dart';

import '../di/scheduling_factory.dart';
import 'scheduling_date_view.dart';

abstract class SchedulingDateProtocol extends SchedulingDateViewModelProtocol {
  void Function()? goToSchedulingDone;
  void Function()? onTapPreviousFormStep;
  void Function()? onTapDatePicker;

  void setDateOption(DateTime date);
}

class SchedulingDateViewController extends StatefulWidget {
  final SchedulingDateProtocol viewModel;

  const SchedulingDateViewController({super.key, required this.viewModel});

  @override
  State<SchedulingDateViewController> createState() => _SchedulingDateViewControllerState();
}

class _SchedulingDateViewControllerState extends State<SchedulingDateViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return SchedulingDateView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.goToSchedulingDone = () {
      Navigator.pushNamed(context, SchedulingFactory.schedulingDoneRoute);
    };

    widget.viewModel.onTapPreviousFormStep = () {
      Navigator.pop(context);
    };

    widget.viewModel.onTapDatePicker = () async {
      final selectedDate = DateTime.now().toUtc().subtract(const Duration(hours: 3));

      final picked = await showDatePicker(
        context: context,
        firstDate: DateTime.now().add(const Duration(days: 1)),
        lastDate: DateTime.now().add(const Duration(days: 365)),
        // selectableDayPredicate: _decideWhichDayToEnable,
      );
      if (picked != null && picked != selectedDate) {
        widget.viewModel.setDateOption(picked);
      }
    };
  }

  bool _decideWhichDayToEnable(DateTime day) {
    final today = DateTime.now();

    final isSaturday = day.weekday == DateTime.saturday;
    final isSunday = day.weekday == DateTime.sunday;
    final isSameDay = day.isAtSameMomentAs(DateTime(today.year, today.month, today.day));

    if (isSameDay || isSaturday || isSunday) return false;

    return true;
  }
}
