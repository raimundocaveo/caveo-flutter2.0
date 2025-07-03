import 'package:flutter/material.dart';

import '../../../../../../design-system/tokens.dart';
import '../../../../domain/models/digital_certificate_personal_model.dart';
import '../../../../view_models/digital_certificate_personal_viewmodel.dart';
import 'in_person_widget.dart';
import 'online_queue_widget.dart';
import 'online_schedule_widget.dart';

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
            return _renderActionWidget(viewModel.digitalCertificatePersonalModel.scheduleType);
          },
        ),
      ),
    );
  }

  Widget _renderActionWidget(DigitalCertificateScheduleType scheduleType) {
    switch (scheduleType) {
      case DigitalCertificateScheduleType.onlineSchedule:
        return OnlineScheduleWidget(viewModel: viewModel);
      case DigitalCertificateScheduleType.onlineQueue:
        return OnlineQueueWidget(viewModel: viewModel);
      case DigitalCertificateScheduleType.inPerson:
        return InPersonWidget(viewModel: viewModel);
      default:
        return const SizedBox.shrink();
    }
  }
}
