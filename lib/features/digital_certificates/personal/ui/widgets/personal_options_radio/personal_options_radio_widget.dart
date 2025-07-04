import 'package:flutter/material.dart';

import '../../../domain/models/digital_certificate_personal_model.dart';
import 'personal_options_option.dart';
import 'personal_options_radio_item_widget.dart';

class PersonalOptionsRadioWidget extends StatefulWidget {
  final DigitalCertificateScheduleType selectedScheduleType;
  final int selectedIndex;
  final Function(DigitalCertificateScheduleType) onSelectionChanged;
  final List<PersonalOptionsOption> options;

  const PersonalOptionsRadioWidget({
    super.key,
    required this.selectedScheduleType,
    this.selectedIndex = 0,
    required this.onSelectionChanged,
    required this.options,
  });

  @override
  State<PersonalOptionsRadioWidget> createState() => _PersonalOptionsRadioState();
}

class _PersonalOptionsRadioState extends State<PersonalOptionsRadioWidget> {
  int? _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
  }

  void _onSelectionChanged(DigitalCertificateScheduleType scheduleType) {
    setState(() {
      _selectedIndex = widget.options.indexWhere((option) => option.type == scheduleType);
      widget.onSelectionChanged(scheduleType);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(widget.options.length, (index) {
        final option = widget.options[index];
        final isSelected = _selectedIndex == index;

        return PersonalOptionsRadioItemWidget(
          option: option,
          isSelected: isSelected,
          onTap: () => _onSelectionChanged(option.type),
        );
      }),
    );
  }
}
