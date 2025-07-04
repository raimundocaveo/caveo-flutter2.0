import 'package:flutter/material.dart';

import '../../../../../../design-system/tokens.dart';
import '../../../../../../design-system/ui/button.dart';
import '../../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../view_models/digital_certificate_personal_viewmodel.dart';
import '../../../digital_certificate_personal_scheduled_screen.dart';

class InPersonWidget extends StatelessWidget {
  final DigitalCertificatePersonalViewModel viewModel;

  const InPersonWidget({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ButtonWidget(
          text: 'Fazer agendamento e-CPF',
          isDisabled: viewModel.loadCommand.isRunning,
          onPressed: () => (
            Navigator.of(context).push(
              context.createPageUpTransition(
                const DigitalCertificatePersonalScheduledScreen(),
              ),
            ),
          ),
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
