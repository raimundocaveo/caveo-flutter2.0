import 'package:flutter/material.dart';

import '../data/models/digital_certificate_model.dart';
import '../data/models/digital_certificate_schedule_option.dart';

class DigitalCertificateOptionsRadioWidget extends StatefulWidget {
  const DigitalCertificateOptionsRadioWidget({
    super.key,
    required this.selectedScheduleType,
    required this.selectedIndex,
    required this.onSelectionChanged,
    required this.options,
  });

  final DigitalCertificateScheduleType selectedScheduleType;
  final int selectedIndex;
  final Function(DigitalCertificateScheduleType) onSelectionChanged;
  final List<DigitalCertificateScheduleOption> options;

  @override
  State<DigitalCertificateOptionsRadioWidget> createState() =>
      _DigitalCertificateOptionsRadioWidgetState();
}

class _DigitalCertificateOptionsRadioWidgetState
    extends State<DigitalCertificateOptionsRadioWidget> {
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.selectedIndex >= 0 ? widget.selectedIndex : 0;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: widget.options.asMap().entries.map((entry) {
        final index = entry.key;
        final option = entry.value;

        return RadioListTile<int>(
          title: Text(option.type.translated),
          subtitle: Text(option.type.description),
          value: index,
          groupValue: selectedIndex,
          onChanged: (value) {
            if (value != null) {
              setState(() {
                selectedIndex = value;
              });
              widget.onSelectionChanged(option.type);
            }
          },
        );
      }).toList(),
    );
  }
}
