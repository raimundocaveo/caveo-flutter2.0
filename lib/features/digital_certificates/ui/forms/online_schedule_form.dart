import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../../design-system/tokens.dart';
import '../../../../../../design-system/ui/input_info/input_info_card_widget.dart';

class OnlineScheduleFormWidget extends StatelessWidget {
  final DateTime? date;
  final String? time;

  const OnlineScheduleFormWidget({
    super.key,
    this.date,
    this.time,
  });

  @override
  Widget build(BuildContext context) {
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
              value: date != null ? DateFormat('dd/MM/yyyy').format(date!) : null,
              onTap: () {},
            ),
            InputInfoRow(
              label: 'Horário do agendamento',
              value: time,
              onTap: () {},
            ),
          ],
        ),
      ],
    );
  }
}
