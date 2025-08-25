import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
import '../data/models/digital_certificate_model.dart';
import '../data/models/digital_certificate_schedule_option.dart';
import '../ui/digital_certificate_scaffold_bottom_bar_widget.dart';
import '../ui/digital_certificate_scaffold_content_widget.dart';
import '../ui/digital_certificate_scaffold_top_bar_widget.dart';
import '../ui/digital_certificate_scaffold_widget.dart';
import '../view_models/base_digital_certificate_viewmodel.dart';
import 'schedule_type_radio/schedule_type_options_list_radio_widget.dart';

abstract class BaseDigitalCertificateOptionsScreen<
    T extends BaseDigitalCertificateViewModel> extends StatefulWidget {
  const BaseDigitalCertificateOptionsScreen({super.key});
}

abstract class BaseDigitalCertificateOptionsScreenState<
    T extends BaseDigitalCertificateViewModel,
    S extends BaseDigitalCertificateOptionsScreen<T>> extends State<S> {
  late T viewModel;

  // Abstract method to be implemented by subclasses
  Widget buildOptionsWidget({
    required DigitalCertificateScheduleType selectedScheduleType,
    required int selectedIndex,
    required Function(DigitalCertificateScheduleType) onSelectionChanged,
    required List<DigitalCertificateScheduleOption> options,
  });

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel = Provider.of<T>(context, listen: false);
    });
  }

  void _handleConfirm() {
    if (viewModel.selectedScheduleType !=
        viewModel.digitalCertificateModel.scheduleType) {
      viewModel.updateScheduleType(viewModel.selectedScheduleType);
    }
    Navigator.pop(context, true);
  }

  void _handleBack() {
    Navigator.pop(context, false);
  }

  void onSelectionChanged(DigitalCertificateScheduleType scheduleType) {
    viewModel.selectedScheduleType = scheduleType;
  }

  final options = [
    const DigitalCertificateScheduleOption(
      type: DigitalCertificateScheduleType.onlineQueue,
      isRecommended: true,
    ),
    const DigitalCertificateScheduleOption(
      type: DigitalCertificateScheduleType.onlineSchedule,
    ),
    const DigitalCertificateScheduleOption(
      type: DigitalCertificateScheduleType.inPerson,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<T>();

    final selectedIndex = options.indexWhere((option) =>
        option.type == viewModel.digitalCertificateModel.scheduleType);

    return DigitalCertificateScaffoldWidget(
      onRefresh: () async {},
      appBarBackgroundColor: Tokens.colors.lightBackground.s100,
      topBar: DigitalCertificateScaffoldTopBarWidget.defaultStyle(
        title: 'Escolha a forma de agendamento',
        description:
            'A forma de agendamento é como você vai emitir o certificado digital.',
        icon: Icons.close,
        onBackPressed: _handleBack,
      ),
      content: DigitalCertificateScaffoldContentWidget(
        mediaQuery: MediaQuery.of(context),
        children: [
          ScheduleTypeOptionsListRadioWidget(
            selectedScheduleType: viewModel.selectedScheduleType,
            selectedIndex: selectedIndex,
            onSelectionChanged: onSelectionChanged,
            options: options,
          ),
        ],
      ),
      bottomBar: DigitalCertificateScaffoldBottomBarWidget(
        child: ButtonWidget(
          text: 'Confirmar',
          onPressed: _handleConfirm,
        ),
      ),
    );
  }
}
