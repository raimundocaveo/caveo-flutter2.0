import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../design-system/tokens.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';
import '../view_models/digital_certificate_personal_options_viewmodel.dart';
import 'widgets/digital_certificate_personal_options/digital_certificate_personal_options_bottom_bar.dart';
import 'widgets/digital_certificate_personal_shedule_place_options_radio/digital_certificate_personal_shedule_place_options.dart';
import 'widgets/digital_certificate_personal_shedule_place_options_radio/digital_certificate_personal_shedule_place_options_radio.dart';

class DigitalCertificatePersonalSchedulePlaceScreen extends StatefulWidget {
  const DigitalCertificatePersonalSchedulePlaceScreen({super.key});

  @override
  State<DigitalCertificatePersonalSchedulePlaceScreen> createState() => _DigitalCertificatePersonalSchedulePlaceScreenState();
}

  class _DigitalCertificatePersonalSchedulePlaceScreenState extends State<DigitalCertificatePersonalSchedulePlaceScreen> {

  @override
  void initState() {
    super.initState();  
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _handleConfirm() {
    Navigator.pop(context, true);
  }

  void _handleBack() {
    Navigator.pop(context, false);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DigitalCertificatePersonalOptionsViewModel>();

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
                'Escolha o local de agendamento',
                style: Tokens.typography.heading01Medium.copyWith(
                  color: Tokens.colors.neutralDark.s500,
                ),
              ),
              SizedBox(height: Tokens.spacing.s12),
              Text(
                'O local do agendamento é onde você vai fazer a emissão presencial do certificado digital.',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutralDark.s500,
                ),
              ),
              SizedBox(height: Tokens.spacing.s12),
              DigitalCertificateSchedulePlaceRadio(
                selectedScheduleType: viewModel.selectedScheduleType,
                selectedIndex: 0,
                onSelectionChanged: (index) {},
                options: [
                  SchedulePlaceOption(title: 'À 2.5 km de você', description: 'R. Funchal, 263 - Vila Olímpia, São Paulo - SP, 04551-060', isRecommended: true),
                  SchedulePlaceOption(title: 'À 8 km de você', description: 'Travessa São Manuel - Sapopemba, São Paulo - SP, 03276-112'),
                  SchedulePlaceOption(title: 'À 12 km de você', description: 'Rua Antônio Esper - Jardim São Luís, São Paulo - SP, 05844-010'),
                ],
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
