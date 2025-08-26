import 'package:flutter/material.dart';

import '../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../data/models/digital_certificate_model.dart';
import '../../data/validators/in_personal_schedule_validator.dart';
import '../../data/validators/online_schedule_validator.dart';
import '../../personal/ui/personal_queue_screen.dart';
import '../actions/enter_queue_action_widget.dart';
import '../actions/online_scheduler_action_widget.dart';

abstract class BaseDigitalCertificateBottomBarWidget<T>
    extends StatelessWidget {
  const BaseDigitalCertificateBottomBarWidget({
    super.key,
    required this.viewModel,
  });

  final T viewModel;

  // Abstract methods to be implemented by subclasses
  DigitalCertificateModel get digitalCertificateModel;
  bool get isScheduleCommandRunning;
  bool get isLoadCommandRunning;
  VoidCallback get onSchedulePressed;
  String get scheduleButtonText; // "Fazer agendamento e-CNPJ" or "e-CPF"

  Future<void> _enterQueue(BuildContext context) async {
    await Navigator.of(context).push(
      context.createPageUpTransition(
        const QueueWebViewScreen(
          url: 'https://www.google.com',
        ),
      ),
    );
  }

  SchedulerActionWidget _buildSchedulerWidget({
    required BuildContext context,
    required bool isValid,
  }) {
    return SchedulerActionWidget(
      isDisabled: isScheduleCommandRunning,
      isLoading: isScheduleCommandRunning,
      isValid: isValid,
      text: scheduleButtonText,
      onSchedulePressed: onSchedulePressed,
      onEnterQueuePressed: () => _enterQueue(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheduleType = digitalCertificateModel.scheduleType;

    final isOnlineScheduleValid =
        OnlineScheduleValidator().validate(digitalCertificateModel).isValid;
    final isInPersonScheduleValid =
        InPersonalScheduleValidator().validate(digitalCertificateModel).isValid;

    final widgetMap = {
      DigitalCertificateScheduleType.onlineSchedule: _buildSchedulerWidget(
        context: context,
        isValid: isOnlineScheduleValid,
      ),
      DigitalCertificateScheduleType.onlineQueue: EnterQueueActionWidget(
        isDisabled: isScheduleCommandRunning,
        isLoading: isLoadCommandRunning,
        onEnterQueuePressed: () => _enterQueue(context),
      ),
      DigitalCertificateScheduleType.inPerson: _buildSchedulerWidget(
        context: context,
        isValid: isInPersonScheduleValid,
      ),
    };

    return widgetMap[scheduleType] ?? const SizedBox.shrink();
  }
}
