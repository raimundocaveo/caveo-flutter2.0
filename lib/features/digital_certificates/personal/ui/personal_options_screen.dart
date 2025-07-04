import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../ui/digital_certificate_scaffold_bottom_bar_widget.dart';
import '../../ui/digital_certificate_scaffold_content_widget.dart';
import '../../ui/digital_certificate_scaffold_top_bar_widget.dart';
import '../../ui/digital_certificate_scaffold_widget.dart';
import '../domain/models/digital_certificate_personal_model.dart';
import '../view_models/personal_options_viewmodel.dart';
import '../view_models/personal_viewmodel.dart';
import 'widgets/personal_options_radio/personal_options_option.dart';
import 'widgets/personal_options_radio/personal_options_radio_widget.dart';

class PersonalOptionsScreen extends StatefulWidget {
  const PersonalOptionsScreen({super.key});

  @override
  State<PersonalOptionsScreen> createState() => _PersonalOptionsScreenState();
}

class _PersonalOptionsScreenState extends State<PersonalOptionsScreen> {
  late PersonalOptionsViewModel viewModel;
  late PersonalViewModel viewModelPersonal;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel = Provider.of<PersonalOptionsViewModel>(context, listen: false);
      viewModelPersonal = Provider.of<PersonalViewModel>(context, listen: false);
      viewModel.selectScheduleTypeCommand.addListener(_listenableSelectScheduleType);
    });
  }

  @override
  void dispose() {
    viewModel.selectScheduleTypeCommand.removeListener(_listenableSelectScheduleType);
    super.dispose();
  }

  Future<void> _listenableSelectScheduleType() async {
    if (viewModel.selectScheduleTypeCommand.isSuccess) {
      Navigator.pop(context, true);
    }
  }

  void _handleConfirm() {
    viewModelPersonal.updateScheduleType(viewModel.selectedScheduleType);
    Navigator.pop(context, true);
  }

  void _handleBack() {
    Navigator.pop(context, false);
  }

  void onSelectionChanged(DigitalCertificateScheduleType scheduleType) {
    viewModel.selectedScheduleType = scheduleType;
  }

  final options = [
    PersonalOptionsOption(
      type: DigitalCertificateScheduleType.onlineQueue,
      isRecommended: true,
    ),
    PersonalOptionsOption(
      type: DigitalCertificateScheduleType.onlineSchedule,
    ),
    PersonalOptionsOption(
      type: DigitalCertificateScheduleType.inPerson,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalOptionsViewModel>();

    final selectedIndex = options.indexWhere((option) => option.type == viewModel.selectedScheduleType);

    return DigitalCertificateScaffoldWidget(
      onRefresh: () async {},
      appBarBackgroundColor: Tokens.colors.lightBackground.s100,
      topBar: DigitalCertificateScaffoldTopBarWidget.defaultStyle(
        title: 'Escolha a forma de agendamento',
        description: 'A forma de agendamento é como você vai emitir o certificado digital.',
        icon: Icons.close,
        onBackPressed: _handleBack,
      ),
      content: DigitalCertificateScaffoldContentWidget(
        mediaQuery: MediaQuery.of(context),
        children: [
          PersonalOptionsRadioWidget(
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
