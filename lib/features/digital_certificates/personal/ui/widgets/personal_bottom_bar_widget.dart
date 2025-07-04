import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../data/validators/in_personal_schedule_validator.dart';
import '../../../data/validators/online_schedule_validator.dart';
import '../../domain/models/digital_certificate_personal_model.dart';
import '../../view_models/personal_viewmodel.dart';
import '../personal_queue_screen.dart';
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

  Future<void> _navigateToScheduledScreen(BuildContext context) async {
    await Navigator.of(context).push(
      context.createPageUpTransition(
        const PersonalScheduledScreen(),
      ),
    );
  }

  Future<void> _enterQueue(BuildContext context) async {
    await Navigator.of(context).push(
      context.createPageUpTransition(
        const QueueWebViewScreen(
          url: 'https://www.google.com',
        ),
      ),
    );
  }

  Widget _buildInPersonWidget(BuildContext context) {
    final isValid = InPersonalScheduleValidator().validate(viewModel.digitalCertificatePersonalModel).isValid;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ButtonWidget(
          text: 'Fazer agendamento e-CPF',
          isDisabled: !isValid || viewModel.loadCommand.isRunning,
          onPressed: () => _navigateToScheduledScreen(context),
        ),
        SizedBox(height: Tokens.spacing.s16),
        ButtonWidget(
          text: 'Entrar na fila',
          isDisabled: viewModel.loadCommand.isRunning,
          onPressed: () => _enterQueue(context),
          variant: ButtonVariant.ghost,
        ),
      ],
    );
  }

  Widget _buildOnlineScheduleWidget(BuildContext context) {
    final isValid = OnlineScheduleValidator().validate(viewModel.digitalCertificatePersonalModel).isValid;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ButtonWidget(
          text: 'Fazer agendamento e-CPF',
          isDisabled: !isValid || viewModel.loadCommand.isRunning,
          onPressed: () => _navigateToScheduledScreen(context),
        ),
        SizedBox(height: Tokens.spacing.s16),
        ButtonWidget(
          text: 'Entrar na fila',
          isDisabled: viewModel.loadCommand.isRunning,
          onPressed: () => _enterQueue(context),
          variant: ButtonVariant.ghost,
        ),
      ],
    );
  }

  Widget _buildOnlineQueueWidget(BuildContext context) {
    return ButtonWidget(
      text: 'Entrar na fila',
      isDisabled: viewModel.loadCommand.isRunning,
      onPressed: () => _enterQueue(context),
    );
  }
}
