import 'package:flutter/material.dart';

import '../../data/models/digital_certificate_model.dart';
import '../../data/models/digital_certificate_schedule_option.dart';
import 'schedule_type_options.dart';
import 'schedule_type_options_radio_item_widget.dart';

class ScheduleTypeOptionsListRadioWidget extends StatefulWidget {
  final DigitalCertificateScheduleType selectedScheduleType;
  final int selectedIndex;
  final Function(DigitalCertificateScheduleType) onSelectionChanged;
  final List<DigitalCertificateScheduleOption> options;

  const ScheduleTypeOptionsListRadioWidget({
    super.key,
    required this.selectedScheduleType,
    this.selectedIndex = 0,
    required this.onSelectionChanged,
    required this.options,
  });

  @override
  State<ScheduleTypeOptionsListRadioWidget> createState() =>
      _ScheduleTypeOptionsRadioState();
}

class _ScheduleTypeOptionsRadioState
    extends State<ScheduleTypeOptionsListRadioWidget> {
  int? _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
  }

  void _onSelectionChanged(DigitalCertificateScheduleType scheduleType) {
    setState(() {
      _selectedIndex =
          widget.options.indexWhere((option) => option.type == scheduleType);
      widget.onSelectionChanged(scheduleType);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(widget.options.length, (index) {
        final option = widget.options[index];
        final isSelected = _selectedIndex == index;

        return ScheduleTypeOptionsRadioItemWidget(
          option: ScheduleTypeOptions(
            type: option.type,
            isRecommended: option.isRecommended,
          ),
          isSelected: isSelected,
          onTap: () => _onSelectionChanged(option.type),
        );
      }),
    );
  }
}
