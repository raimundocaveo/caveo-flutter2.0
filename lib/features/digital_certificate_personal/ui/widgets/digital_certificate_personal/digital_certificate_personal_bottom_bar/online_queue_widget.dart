import 'package:flutter/material.dart';

import '../../../../../../design-system/ui/button.dart';
import '../../../../view_models/digital_certificate_personal_viewmodel.dart';

class OnlineQueueWidget extends StatelessWidget {
  final DigitalCertificatePersonalViewModel viewModel;

  const OnlineQueueWidget({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ButtonWidget(
      text: 'Entrar na fila',
      isDisabled: viewModel.loadCommand.isRunning,
      onPressed: () => (),
    );
  }
}
