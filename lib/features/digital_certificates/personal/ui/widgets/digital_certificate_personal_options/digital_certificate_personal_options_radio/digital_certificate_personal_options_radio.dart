import 'package:flutter/material.dart';

import '../../../../domain/models/digital_certificate_personal_model.dart';
import 'digital_certificate_personal_options.dart';
import 'digital_certificate_personal_options_radio_item.dart';

class DigitalCertificateScheduleRadio extends StatefulWidget {
  final DigitalCertificateScheduleType selectedScheduleType;
  final int selectedIndex;
  final Function(DigitalCertificateScheduleType) onSelectionChanged;
  final List<ScheduleOption> options;

  const DigitalCertificateScheduleRadio({
    super.key,
    required this.selectedScheduleType,
    this.selectedIndex = 0,
    required this.onSelectionChanged,
    required this.options,
  });

  @override
  State<DigitalCertificateScheduleRadio> createState() => _DigitalCertificateScheduleRadioState();
}

class _DigitalCertificateScheduleRadioState extends State<DigitalCertificateScheduleRadio> {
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

        return DigitalCertificatePersonalOptionsRadioItem(
          option: option,
          isSelected: isSelected,
          onTap: () => _onSelectionChanged(option.type),
        );
      }),
    );
  }
}
