import 'package:flutter/material.dart';

import '../../../../../../design-system/tokens.dart';
import '../../../../../../design-system/ui/button.dart';
import '../../../../view_models/digital_certificate_personal_viewmodel.dart';

class OnlineScheduleWidget extends StatelessWidget {
  final DigitalCertificatePersonalViewModel viewModel;

  const OnlineScheduleWidget({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ButtonWidget(
          text: 'Fazer agendamento e-CPF',
          isDisabled: viewModel.loadCommand.isRunning,
          onPressed: () => (),
        ),
        SizedBox(height: Tokens.spacing.s16),
        ButtonWidget(
          text: 'Entrar na fila',
          isDisabled: viewModel.loadCommand.isRunning,
          onPressed: () => (),
          variant: ButtonVariant.ghost,
        ),
      ],
    );
  }
}
