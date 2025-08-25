import 'package:flutter/material.dart';

import '../../../../../design-system/ui/button.dart';
import '../../../data/models/digital_certificate_model.dart';
import '../../../data/validators/in_personal_schedule_validator.dart';
import '../../../data/validators/online_schedule_validator.dart';
import '../../../ui/actions/enter_queue_action_widget.dart';
import '../../../ui/actions/online_scheduler_action_widget.dart';
import '../../view_models/legal_person_viewmodel.dart';

class LegalPersonBottomBarWidget extends StatelessWidget {
  const LegalPersonBottomBarWidget({
    super.key,
    required this.viewModel,
  });

  final LegalPersonViewModel viewModel;

  void _enterQueue(BuildContext context) {
    // Same implementation as PersonalBottomBarWidget
  }

  @override
  Widget build(BuildContext context) {
    final scheduleType = viewModel.digitalCertificateModel.scheduleType;

    final isOnlineScheduleValid = OnlineScheduleValidator()
        .validate(viewModel.digitalCertificateModel)
        .isValid;
    final isInPersonScheduleValid = InPersonalScheduleValidator()
        .validate(viewModel.digitalCertificateModel)
        .isValid;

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
