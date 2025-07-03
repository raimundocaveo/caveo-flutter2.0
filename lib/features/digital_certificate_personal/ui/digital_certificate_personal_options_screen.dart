import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../design-system/tokens.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';
import '../domain/models/digital_certificate_personal_model.dart';
import '../view_models/digital_certificate_personal_options_viewmodel.dart';
import '../view_models/digital_certificate_personal_viewmodel.dart';
import 'widgets/digital_certificate_personal_options/digital_certificate_personal_options_bottom_bar.dart';
import 'widgets/digital_certificate_personal_options/digital_certificate_personal_options_radio/digital_certificate_personal_options.dart';
import 'widgets/digital_certificate_personal_options/digital_certificate_personal_options_radio/digital_certificate_personal_options_radio.dart';

class DigitalCertificatePersonalOptionsScreen extends StatefulWidget {
  const DigitalCertificatePersonalOptionsScreen({super.key});

  @override
  State<DigitalCertificatePersonalOptionsScreen> createState() => _DigitalCertificatePersonalOptionsScreenState();
}

class _DigitalCertificatePersonalOptionsScreenState extends State<DigitalCertificatePersonalOptionsScreen> {
  late DigitalCertificatePersonalOptionsViewModel _viewModel;
  late DigitalCertificatePersonalViewModel _viewModelPersonal;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _viewModel = context.read<DigitalCertificatePersonalOptionsViewModel>();
      _viewModel.selectScheduleTypeCommand.addListener(_listenableSelectScheduleType);
      _viewModelPersonal = context.read<DigitalCertificatePersonalViewModel>();
    });
  }

  @override
  void dispose() {
    _viewModel.selectScheduleTypeCommand.removeListener(_listenableSelectScheduleType);
    super.dispose();
  }

  Future<void> _listenableSelectScheduleType() async {
    if (_viewModel.selectScheduleTypeCommand.isSuccess) {
      Navigator.pop(context, true);
    }
  }

  void _handleConfirm() {
    _viewModelPersonal.updateScheduleType(_viewModel.selectedScheduleType);
    Navigator.pop(context, true);
  }

  void _handleBack() {
    Navigator.pop(context, false);
  }

  void onSelectionChanged(DigitalCertificateScheduleType scheduleType) {
    setState(() {
      _viewModel.selectedScheduleType = scheduleType;
      _viewModelPersonal.digitalCertificatePersonalModel.scheduleType = scheduleType;
    });
  }

  final options = [
    ScheduleOption(
      type: DigitalCertificateScheduleType.onlineQueue,
      title: 'Fila de atendimento',
      description: 'O agendamento acontece agora por videoconferência por dentro do aplicativo Caveo.',
      isRecommended: true,
    ),
    ScheduleOption(
      type: DigitalCertificateScheduleType.inPerson,
      title: 'Presencial',
      description: 'O agendamento ocorrerá na data agendada no local selecionado.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DigitalCertificatePersonalOptionsViewModel>();

    final selectedIndex = options.indexWhere((option) => option.type == viewModel.selectedScheduleType);

    return Scaffold(
      backgroundColor: Tokens.colors.lightBackground.s100,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Tokens.colors.lightBackground.s100,
        surfaceTintColor: Tokens.colors.lightBackground.s100,
        automaticallyImplyLeading: false,
        elevation: 0,
        leading: IconButton(
          onPressed: _handleBack,
          icon: const Icon(Icons.close),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(Tokens.spacing.s20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SvgViewer(
                width: 32,
                assetPath: Constants.icCaveoSmilePath,
              ),
              SizedBox(height: Tokens.spacing.s12),
              Text(
                'Escolha a forma de agendamento',
                style: Tokens.typography.heading01Medium.copyWith(
                  color: Tokens.colors.neutralDark.s500,
                ),
              ),
              SizedBox(height: Tokens.spacing.s12),
              Text(
                'A forma de agendamento é como você vai emitir o certificado digital.',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutralDark.s500,
                ),
              ),
              SizedBox(height: Tokens.spacing.s12),
              DigitalCertificateScheduleRadio(
                selectedScheduleType: viewModel.selectedScheduleType,
                selectedIndex: selectedIndex,
                onSelectionChanged: onSelectionChanged,
                options: options,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: DigitalCertificatePersonalOptionsBottomBar(
        viewModel: viewModel,
        onConfirm: _handleConfirm,
      ),
    );
  }
}
