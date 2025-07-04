import 'package:flutter/material.dart';

import '../../../domain/models/digital_certificate_personal_model.dart';
import 'digital_certificate_personal_shedule_place_options.dart';
import 'digital_certificate_personal_shedule_place_options_radio_item.dart';

class DigitalCertificateSchedulePlaceRadio extends StatefulWidget {
  final DigitalCertificateScheduleType selectedScheduleType;
  final int selectedIndex;
  final Function(DigitalCertificateScheduleType) onSelectionChanged;
  final List<SchedulePlaceOption> options;

  const DigitalCertificateSchedulePlaceRadio({
    super.key,
    required this.selectedScheduleType,
    this.selectedIndex = 0,
    required this.onSelectionChanged,
    required this.options,
  });

  @override
  State<DigitalCertificateSchedulePlaceRadio> createState() => _DigitalCertificateSchedulePlaceRadioState();
}

class _DigitalCertificateSchedulePlaceRadioState extends State<DigitalCertificateSchedulePlaceRadio> {
  int? _selectedIndex;



  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
  }


  void _onSelectionChanged(int index) {
    setState(() {
      _selectedIndex = index;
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
          onTap: () => _onSelectionChanged(index),
        );
      }),
    );
  }
}
