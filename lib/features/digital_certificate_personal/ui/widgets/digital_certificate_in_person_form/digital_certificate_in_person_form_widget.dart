import 'package:flutter/material.dart';

import '../../../../../../design-system/tokens.dart';
import '../../../../../../design-system/ui/input_info/input_info_card_widget.dart';
import '../../../view_models/digital_certificate_personal_viewmodel.dart';

class DigitalCertificateInPersonFormWidget extends StatelessWidget {
  final DigitalCertificatePersonalViewModel viewModel;

  const DigitalCertificateInPersonFormWidget({
    super.key,
    required this.viewModel,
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
              value: '10/05/2025',
              onTap: () {},
            ),
            InputInfoRow(
              label: 'Horário do agendamento',
              value: '10:00',
              onTap: () {},
            ),
            InputInfoRow(
              label: 'Local do agendamento',
              value: 'R. Funchal, 263 - Vila Olímpia, São Paulo - SP, 04551-060',
              onTap: () {},
            ),
          ],
        ),
      ],
    );
  }
}
