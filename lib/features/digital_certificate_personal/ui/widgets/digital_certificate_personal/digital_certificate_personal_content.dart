import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../support/placeholders/loading_placeholder.dart';
import '../../../view_models/digital_certificate_personal_viewmodel.dart';
import '../digital_certificate_scheduler_type_select/digital_certificate_scheduler_type_select_widget.dart';

class DigitalCertificatePersonalContent extends StatelessWidget {
  final DigitalCertificatePersonalViewModel viewModel;
  final MediaQueryData mediaQuery;
  final VoidCallback onOptionsPressed;

  const DigitalCertificatePersonalContent({
    required this.viewModel,
    required this.mediaQuery,
    required this.onOptionsPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: viewModel.loadCommand,
      builder: (context, _, __) {
        if (viewModel.loadCommand.isRunning) {
          return SizedBox(
            height: mediaQuery.size.height * 0.5,
            child: const Center(
              child: LoadingPlaceholder(),
            ),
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
              'Forma de agendamento',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),

            SizedBox(height: Tokens.spacing.s12),

            DigitalCertificateSchedulerTypeSelectWidget(
              selectedType: viewModel.digitalCertificatePersonalModel.scheduleType,
              onPressed: onOptionsPressed,
            ),
          ],
        );
      },
    );
  }
}