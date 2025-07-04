import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DigitalCertificateTimePickerWidget extends StatefulWidget {
  final List<DateTime> timers;
  final DateTime? initialSelectedTime;
  final ValueChanged<DateTime>? onTimeSelected;

  const DigitalCertificateTimePickerWidget({
    Key? key,
    required this.timers,
    this.initialSelectedTime,
    this.onTimeSelected,
  }) : super(key: key);

  @override
  State<DigitalCertificateTimePickerWidget> createState() => _DigitalCertificateTimePickerWidgetState();
}

class _DigitalCertificateTimePickerWidgetState extends State<DigitalCertificateTimePickerWidget> {
  DateTime? _selectedTime;
  bool _isExpanded = false;
  final _timeFormatter = DateFormat.Hm();

  @override
  void initState() {
    super.initState();
    _selectedTime = widget.initialSelectedTime;
  }

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      initiallyExpanded: _isExpanded,
      onExpansionChanged: (expanded) {
        setState(() {
          _isExpanded = expanded;
        });
      },

      title: const Text('Escolha o horário'),

      children: widget.timers.map((time) {
        return RadioListTile<DateTime>(
          value: time,
          groupValue: _selectedTime,
          title: Text(_timeFormatter.format(time)),
          onChanged: (value) {
            if (value != null) {
              setState(() {
                _selectedTime = value;
              });

              if (widget.onTimeSelected != null) {
                widget.onTimeSelected?.call(value);
              }
            }
          },
        );
      }).toList(),
    );
  }
}
