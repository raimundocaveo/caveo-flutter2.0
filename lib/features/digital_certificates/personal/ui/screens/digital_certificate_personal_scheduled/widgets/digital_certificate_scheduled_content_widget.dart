import 'package:flutter/material.dart';

import '../../../../../../../design-system/tokens.dart';
import '../../../../../../../support/placeholders/loading_placeholder.dart';
import '../../../../view_models/personal_viewmodel.dart';
import 'digital_certificate_scheduled_item.dart';

class DigitalCertificateScheduledContentWidget extends StatelessWidget {
  final PersonalViewModel viewModel;
  final MediaQueryData mediaQuery;

  const DigitalCertificateScheduledContentWidget({
    super.key,
    required this.viewModel,
    required this.mediaQuery,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: viewModel.loadCommand,
      builder: (_, __, ___) {
        if (viewModel.loadCommand.isRunning) {
          return SizedBox(
            height: mediaQuery.size.height * 0.5,
            child: const Center(child: LoadingPlaceholder()),
          );
        }

        return ListView(
          padding: EdgeInsets.symmetric(
            horizontal: Tokens.spacing.s20,
            vertical: Tokens.spacing.s32,
          ),
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            Text(
              'Seu certificado digital pessoa física foi agendado com sucesso. Confira abaixo as informações.',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s20),
            const DigitalCertificateScheduledItem(
              titleText: 'Forma de agendamento',
              descriptionText: 'Videconferencia Online',
            ),
            SizedBox(height: Tokens.spacing.s16),
            const DigitalCertificateScheduledItem(
              titleText: 'Data e horário do agendamento',
              descriptionText: '10/05/2025 às 15:30',
            ),
            SizedBox(height: Tokens.spacing.s16),
            const DigitalCertificateScheduledItem(
              titleText: 'Local do atendimento',
              descriptionText: 'R. Funchal, 263 - Vila Olímpia, São Paulo - SP, 04551-060',
            ),
          ],
        );
      },
    );
  }
}
