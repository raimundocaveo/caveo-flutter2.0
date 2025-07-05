import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../../design-system/tokens.dart';
import '../../../../../../design-system/ui/input_info/input_info_card_widget.dart';
import '../../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../personal/ui/personal_schedule_date_screen.dart';
import '../../personal/ui/personal_schedule_place_screen.dart';

class InPersonFormWidget extends StatelessWidget {
  final DateTime? date;
  final Function(DateTime) onDateConfirmed;
  final DateTime? time;
  final Function(DateTime) onTimeConfirmed;
  final String? place;

  const InPersonFormWidget({
    super.key,
    this.date,
    required this.onDateConfirmed,
    this.time,
    required this.onTimeConfirmed,
    this.place,
  });

  void _handleDateTap(BuildContext context) {
    Navigator.of(context).push(
      context.createPageUpTransition(
        PersonalScheduleDateScreen(
          selectedDate: date,
          onDateConfirmed: onDateConfirmed,
          selectedTime: time,
          onTimeConfirmed: onTimeConfirmed,
          type: PersonalScheduleDateScreenType.date,
        ),
      ),
    );
  }

  void _handleTimeTap(BuildContext context) {
    Navigator.of(context).push(
      context.createPageUpTransition(
        PersonalScheduleDateScreen(
          selectedDate: date,
          onDateConfirmed: onDateConfirmed,
          selectedTime: time,
          onTimeConfirmed: onTimeConfirmed,
          type: PersonalScheduleDateScreenType.time,
        ),
      ),
    );
  }

  void _handlePlaceTap(BuildContext context) {
    Navigator.of(context).push(
      context.createPageUpTransition(
        const PersonalSchedulePlaceScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dateFormatted = date != null ? DateFormat('dd/MM/yyyy').format(date!) : null;
    final timeFormatted = time != null ? DateFormat('HH:mm').format(time!) : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Informações do agendamento',
          style: Tokens.typography.heading02Medium.copyWith(
            color: Tokens.colors.neutralDark.s700,
          ),
        ),

        SizedBox(height: Tokens.spacing.s12),

        InputInfoCard(
          rows: [
            InputInfoRow(
              label: 'Data de agendamento',
              value: dateFormatted,
              onTap: () => _handleDateTap(context),
            ),
            InputInfoRow(
              label: 'Horário do agendamento',
              value: timeFormatted,
              onTap: () => _handleTimeTap(context),
            ),
            InputInfoRow(
              label: 'Local do agendamento',
              value: place,
              onTap: () => _handlePlaceTap(context),
            ),
          ],
        ),
      ],
    );
  }
}
