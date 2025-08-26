import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../../../design-system/tokens.dart';
import '../../../../../../design-system/ui/input_info/input_info_card_widget.dart';
import '../../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../legal_person/view_models/legal_person_viewmodel.dart';
import '../../view_models/base_digital_certificate_viewmodel.dart';
import '../digital_certificate_schedule_date_screen.dart';
import '../digital_certificate_schedule_place_screen.dart';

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
        DigitalCertificateScheduleDateScreen(
          selectedDate: date,
          onDateConfirmed: onDateConfirmed,
          selectedTime: time,
          onTimeConfirmed: onTimeConfirmed,
          type: DigitalCertificateScheduleDateScreenType.date,
        ),
      ),
    );
  }

  void _handleTimeTap(BuildContext context) {
    Navigator.of(context).push(
      context.createPageUpTransition(
        DigitalCertificateScheduleDateScreen(
          selectedDate: date,
          onDateConfirmed: onDateConfirmed,
          selectedTime: time,
          onTimeConfirmed: onTimeConfirmed,
          type: DigitalCertificateScheduleDateScreenType.time,
        ),
      ),
    );
  }

  void _handlePlaceTap(BuildContext context) {
    Navigator.of(context).push(
      context.createPageUpTransition(
        DigitalCertificateSchedulePlaceScreen(
          viewModel: context.read<LegalPersonViewModel>(),
          
        ),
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
