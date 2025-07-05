import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../design-system/tokens.dart';

class DigitalCertificateTimePickerWidget extends StatefulWidget {
  final List<DateTime> timers;
  final DateTime? initialSelectedTime;
  final ValueChanged<DateTime>? onTimeSelected;
  final bool isExpanded;

  const DigitalCertificateTimePickerWidget({
    Key? key,
    required this.timers,
    this.initialSelectedTime,
    this.onTimeSelected,
    this.isExpanded = false,
  }) : super(key: key);

  @override
  State<DigitalCertificateTimePickerWidget> createState() => _DigitalCertificateTimePickerWidgetState();
}

class _DigitalCertificateTimePickerWidgetState extends State<DigitalCertificateTimePickerWidget> {
  DateTime? _selectedTime;
  final _timeFormatter = DateFormat.Hm();

  @override
  void initState() {
    super.initState();
    _selectedTime = widget.initialSelectedTime;
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(Tokens.borderRadius.r12),
      child: ExpansionTile(
        initiallyExpanded: widget.isExpanded,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Tokens.borderRadius.r12),
        ),
        backgroundColor: Tokens.colors.lightBackground.s500,
        collapsedBackgroundColor: Tokens.colors.lightBackground.s500,
        collapsedIconColor: Tokens.colors.neutralDark.s500,
        iconColor: Tokens.colors.neutralDark.s500,
        title: Text(
          'Escolha o horário', 
          style: Tokens.typography.heading02Medium.copyWith(
            color: Tokens.colors.neutralDark.s500,
          ),
        ),
        children: [
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => _buildTimeTile(widget.timers[index]),
            separatorBuilder: (context, index) => Divider(
              color: Tokens.colors.darkBackground.s50,
              height: 1,
            ),
            itemCount: widget.timers.length,
          )
        ],
      ),
    );
  }


  Widget _buildTimeTile(DateTime time) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTime = time;
        });

        if (widget.onTimeSelected != null) {
          widget.onTimeSelected?.call(time);
        }
      },
      child: Container(
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.symmetric(
          horizontal: Tokens.spacing.s16,
          vertical: Tokens.spacing.s24,
        ),
        decoration: BoxDecoration(
          color: _selectedTime == time ? Tokens.colors.success.s50 : Tokens.colors.lightBackground.s500,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _timeFormatter.format(time),
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            SizedBox(
              width: Tokens.spacing.s24,
              height: Tokens.spacing.s24,
              child: Icon(
                _selectedTime == time ? Icons.check_circle : Icons.circle_outlined,
                color: _selectedTime == time ? Tokens.colors.success.s500 : Tokens.colors.neutralDark.s300,
                size: Tokens.spacing.s24,
              ),
            )
          ],
        ),
      ),
    );
  }
}
