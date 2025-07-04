import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../design-system/tokens.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';
import '../view_models/digital_certificate_personal_options_viewmodel.dart';
import 'widgets/digital_certificate_personal_calendar.dart';
import 'widgets/digital_certificate_personal_options/digital_certificate_personal_options_bottom_bar.dart';

class DigitalCertificatePersonalScheduleDateScreen extends StatefulWidget {
  const DigitalCertificatePersonalScheduleDateScreen({super.key});

  @override
  State<DigitalCertificatePersonalScheduleDateScreen> createState() => _DigitalCertificatePersonalScheduleDateScreenState();
}

class _DigitalCertificatePersonalScheduleDateScreenState extends State<DigitalCertificatePersonalScheduleDateScreen> {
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
                'Escolha a data de agendamento',
                style: Tokens.typography.heading01Medium.copyWith(
                  color: Tokens.colors.neutralDark.s500,
                ),
              ),
              SizedBox(height: Tokens.spacing.s12),
              Text(
                'A data de agendamento é a data que você vai emitir o certificado digital.',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutralDark.s500,
                ),
              ),
              SizedBox(height: Tokens.spacing.s12),
              DigitalCertificatePersonalCalendar(
                selectedDate: null,
                onDateSelected: (date) {},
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
