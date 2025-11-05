import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/utils/datetime_util.dart';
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
  State<SchedulingDateViewController> createState() =>
      _SchedulingDateViewControllerState();
}

class _SchedulingDateViewControllerState
    extends State<SchedulingDateViewController> {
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
      context.push(SchedulingFactory.schedulingDoneRoute);
    };

    widget.viewModel.onTapPreviousFormStep = () {
      context.pop();
    };

    widget.viewModel.onTapDatePicker = () async {
      final currentBrt = DateTime.now().toBrt();

      final picked = await showDatePicker(
        context: context,
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(const Duration(days: 365)),
        selectableDayPredicate: _decideWhichDayToEnable,
      );
      if (picked != null && picked != currentBrt) {
        widget.viewModel.setDateOption(picked);
      }
    };
  }

  bool _decideWhichDayToEnable(DateTime day) {
    final today = DateTime.now();
    final isSaturday = day.weekday == DateTime.saturday;
    final isSunday = day.weekday == DateTime.sunday;
    final isSameDay =
        day.isAtSameMomentAs(DateTime(today.year, today.month, today.day));

    final blockedDates = [
      DateTime(2024, 11, 15),
      DateTime(2024, 11, 20),
      DateTime(2024, 12, 24),
      DateTime(2024, 12, 25),
      DateTime(2024, 12, 31),
      DateTime(2025),
    ];

    final isBlockedDate =
        blockedDates.any((blockedDate) => day.isAtSameMomentAs(blockedDate));

    if (isSameDay || isSaturday || isSunday || isBlockedDate) {
      return false;
    }

    return true;
  }
}
