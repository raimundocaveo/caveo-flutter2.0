import 'package:flutter/material.dart';

import '../../../domain/models/digital_certificate_personal_model.dart';
import '../../../view_models/personal_viewmodel.dart';
import 'in_person_widget.dart';
import 'online_queue_widget.dart';
import 'online_schedule_widget.dart';

class DigitalCertificatePersonalBottomBarWidget extends StatelessWidget {
  const DigitalCertificatePersonalBottomBarWidget({
    super.key,
    required this.viewModel,
  });

  final PersonalViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final scheduleType = viewModel.digitalCertificatePersonalModel.scheduleType;

    final widgetMap = {
      DigitalCertificateScheduleType.onlineSchedule: OnlineScheduleWidget(viewModel: viewModel),
      DigitalCertificateScheduleType.onlineQueue: OnlineQueueWidget(viewModel: viewModel),
      DigitalCertificateScheduleType.inPerson: InPersonWidget(viewModel: viewModel),
    };

    return widgetMap[scheduleType] ?? const SizedBox.shrink();
  }
}
