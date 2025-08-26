import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../ui/digital_certificate_calendar_widget.dart';
import '../ui/digital_certificate_scaffold_bottom_bar_widget.dart';
import '../ui/digital_certificate_scaffold_content_widget.dart';
import '../ui/digital_certificate_scaffold_top_bar_widget.dart';
import '../ui/digital_certificate_scaffold_widget.dart';
import '../ui/digital_certificate_time_picker_widget.dart';

enum DigitalCertificateScheduleDateScreenType {
  date,
  time,
}

class DigitalCertificateScheduleDateScreen extends StatefulWidget {
  final DateTime? selectedDate;
  final Function(DateTime) onDateConfirmed;
  final DateTime? selectedTime;
  final Function(DateTime) onTimeConfirmed;
  final DigitalCertificateScheduleDateScreenType type;

  const DigitalCertificateScheduleDateScreen({
    super.key,
    this.selectedDate,
    required this.onDateConfirmed,
    this.selectedTime,
    required this.onTimeConfirmed,
    required this.type,
  });

  @override
  State<DigitalCertificateScheduleDateScreen> createState() =>
      _DigitalCertificateScheduleDateScreenState();
}

class _DigitalCertificateScheduleDateScreenState
    extends State<DigitalCertificateScheduleDateScreen> {
  DateTime? _selectedDate;
  DateTime? _selectedTime;

  @override
  void initState() {
    super.initState();

    _selectedDate = widget.selectedDate;
    _selectedTime = widget.selectedTime;
  }

  void onDateSelected(date) {
    setState(() {
      _selectedDate = date;
    });
  }

  void onTimeSelected(time) {
    setState(() {
      _selectedTime = time;
    });
  }

  void handleConfirm() {
    if (_selectedDate != null) {
      widget.onDateConfirmed(_selectedDate!);
    }

    if (_selectedTime != null) {
      widget.onTimeConfirmed(_selectedTime!);
    }

    Navigator.pop(context, true);
  }

  void handleBack() {
    Navigator.pop(context, false);
  }

  @override
  Widget build(BuildContext context) {
    final timers = [DateTime(2025, 7, 4, 9), DateTime(2025, 7, 4, 9, 30)];

    return DigitalCertificateScaffoldWidget(
      onRefresh: () async {},
      appBarBackgroundColor: Tokens.colors.lightBackground.s100,
      topBar: DigitalCertificateScaffoldTopBarWidget.defaultStyle(
        title: 'Escolha a data de agendamento',
        description:
            'A data de agendamento é a data que você vai emitir o certificado digital.',
        icon: Icons.close,
        onBackPressed: handleBack,
      ),
      content: DigitalCertificateScaffoldContentWidget(
        mediaQuery: MediaQuery.of(context),
        contentPaddings: EdgeInsets.only(
          left: Tokens.spacing.s20,
          right: Tokens.spacing.s20,
          bottom: Tokens.spacing.s20,
        ),
        children: [
          Container(
            decoration: BoxDecoration(
              color: Tokens.colors.lightBackground.s500,
              borderRadius: BorderRadius.circular(Tokens.borderRadius.r12),
            ),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              DigitalCertificateCalendarWidget(
                selectedDate: _selectedDate,
                onDateSelected: onDateSelected,
              ),
              DigitalCertificateTimePickerWidget(
                timers: timers,
                initialSelectedTime: _selectedTime,
                onTimeSelected: onTimeSelected,
                isExpanded: widget.type == DigitalCertificateScheduleDateScreenType.time,
              )
            ]),
          )
        ],
      ),
      bottomBar: DigitalCertificateScaffoldBottomBarWidget(
        child: ButtonWidget(
          text: 'Confirmar',
          onPressed: handleConfirm,
          isDisabled: _selectedDate == null || _selectedTime == null,
        ),
      ),
    );
  }
}
