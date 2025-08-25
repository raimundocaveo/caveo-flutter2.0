import 'package:flutter/material.dart';

import '../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../data/models/digital_certificate_model.dart';
import '../../../data/validators/in_personal_schedule_validator.dart';
import '../../../data/validators/online_schedule_validator.dart';
import '../../../ui/actions/enter_queue_action_widget.dart';
import '../../../ui/actions/online_scheduler_action_widget.dart';
import '../../view_models/personal_viewmodel.dart';
import '../personal_queue_screen.dart';

class PersonalBottomBarWidget extends StatelessWidget {
  const PersonalBottomBarWidget({
    super.key,
    required this.viewModel,
  });

  Future<void> _enterQueue(BuildContext context) async {
    await Navigator.of(context).push(
      context.createPageUpTransition(
        const QueueWebViewScreen(
          url: 'https://www.google.com',
        ),
      ),
    );
  }

  final PersonalViewModel viewModel;
  
  @override
  Widget build(BuildContext context) {
    final scheduleType = viewModel.digitalCertificateModel.scheduleType;

    final isOnlineScheduleValid = OnlineScheduleValidator().validate(viewModel.digitalCertificateModel).isValid;

    final isInPersonScheduleValid = InPersonalScheduleValidator().validate(viewModel.digitalCertificateModel).isValid;

    final widgetMap = {
      DigitalCertificateScheduleType.onlineSchedule: SchedulerActionWidget(
        isDisabled: viewModel.scheduleDigitalCertificateCommand.isRunning,
        isLoading: viewModel.scheduleDigitalCertificateCommand.isRunning,
        isValid: isOnlineScheduleValid,
        onSchedulePressed: viewModel.scheduleDigitalCertificateCommand.execute,
        onEnterQueuePressed: () => _enterQueue(context),
      ),
      DigitalCertificateScheduleType.onlineQueue: EnterQueueActionWidget(
        isDisabled: viewModel.scheduleDigitalCertificateCommand.isRunning,
        isLoading: viewModel.loadCommand.isRunning,
        onEnterQueuePressed: () => _enterQueue(context),
      ),
      DigitalCertificateScheduleType.inPerson: SchedulerActionWidget(
        isDisabled: viewModel.scheduleDigitalCertificateCommand.isRunning,
        isLoading: viewModel.scheduleDigitalCertificateCommand.isRunning,
        isValid: isInPersonScheduleValid,
        onSchedulePressed: viewModel.scheduleDigitalCertificateCommand.execute,
        onEnterQueuePressed: () => _enterQueue(context),
      ),
    };

    return widgetMap[scheduleType] ?? const SizedBox.shrink();
  }
}
