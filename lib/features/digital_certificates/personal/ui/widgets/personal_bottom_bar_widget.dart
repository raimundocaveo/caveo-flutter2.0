import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../domain/models/digital_certificate_personal_model.dart';
import '../../view_models/personal_viewmodel.dart';
import '../personal_scheduled_screen.dart';

class PersonalBottomBarWidget extends StatelessWidget {
  const PersonalBottomBarWidget({
    super.key,
    required this.viewModel,
  });

  final PersonalViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final scheduleType = viewModel.digitalCertificatePersonalModel.scheduleType;

    final widgetMap = {
      DigitalCertificateScheduleType.onlineSchedule: _buildOnlineScheduleWidget(context),
      DigitalCertificateScheduleType.onlineQueue: _buildOnlineQueueWidget(context),
      DigitalCertificateScheduleType.inPerson: _buildInPersonWidget(context),
    };

    return widgetMap[scheduleType] ?? const SizedBox.shrink();
  }

  Widget _buildInPersonWidget(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ButtonWidget(
          text: 'Fazer agendamento e-CPF',
          isDisabled: viewModel.loadCommand.isRunning,
          onPressed: () => (
            Navigator.of(context).push(
              context.createPageUpTransition(
                const PersonalScheduledScreen(),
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

  Widget _buildOnlineScheduleWidget(BuildContext context) {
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

  Widget _buildOnlineQueueWidget(BuildContext context) {
    return ButtonWidget(
      text: 'Entrar na fila',
      isDisabled: viewModel.loadCommand.isRunning,
      onPressed: () => (),
    );
  }
}
