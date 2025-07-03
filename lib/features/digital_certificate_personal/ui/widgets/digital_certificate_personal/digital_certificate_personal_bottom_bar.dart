import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../view_models/digital_certificate_personal_viewmodel.dart';

class DigitalCertificatePersonalBottomBar extends StatelessWidget {
  const DigitalCertificatePersonalBottomBar({
    super.key,
    required this.viewModel,
  });

  final DigitalCertificatePersonalViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.brandWhite.s500,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 15,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      width: double.infinity,
      padding: EdgeInsets.zero,
      child: SafeArea(
        minimum: EdgeInsets.symmetric(
          horizontal: Tokens.spacing.s16,
        ).copyWith(
          top: Tokens.spacing.s16,
          bottom: Tokens.spacing.s24,
        ),
        child: AnimatedBuilder(
          animation: Listenable.merge([
            viewModel.loadCommand,
          ]),
          builder: (context, child) {
            return ButtonWidget(
              text: 'Entrar na fila',
              isDisabled: viewModel.loadCommand.isRunning,
              onPressed: () => (),
            );
          },
        ),
      ),
    );
  }
}
