import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../ui/digital_certificate_radio/digital_certificate_radio_options.dart';
import '../../ui/digital_certificate_radio/digital_certificate_radio_widget.dart';
import '../../ui/digital_certificate_scaffold_bottom_bar_widget.dart';
import '../../ui/digital_certificate_scaffold_content_widget.dart';
import '../../ui/digital_certificate_scaffold_top_bar_widget.dart';
import '../../ui/digital_certificate_scaffold_widget.dart';

class PersonalSchedulePlaceScreen extends StatefulWidget {
  const PersonalSchedulePlaceScreen({
    super.key,
  });

  @override
  State<PersonalSchedulePlaceScreen> createState() => _PersonalSchedulePlaceScreenState();
}

class _PersonalSchedulePlaceScreenState extends State<PersonalSchedulePlaceScreen> {
  int? selectedIndex;

  @override
  void initState() {
    super.initState();
  }

  void _handleConfirm() {
    Navigator.pop(context, true);
  }

  void _handleBack() {
    Navigator.pop(context, false);
  }

  void _onSelectionChanged(int index, DigitalCertificateRadioOption option) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final options = [
      DigitalCertificateRadioOption(
        title: 'À 2.5 km de você',
        description: 'R. Funchal, 263 - Vila Olímpia, São Paulo - SP, 04551-060',
        isRecommended: true,
      ),
      DigitalCertificateRadioOption(
        title: 'À 8 km de você',
        description: 'Travessa São Manuel - Sapopemba, São Paulo - SP, 03276-112',
      ),
      DigitalCertificateRadioOption(
        title: 'À 12 km de você',
        description: 'Rua Antônio Esper - Jardim São Luís, São Paulo - SP, 05844-010',
      ),
    ];
  
    int? selectedIndex;

    return DigitalCertificateScaffoldWidget(
      onRefresh: () async {},
      appBarBackgroundColor: Tokens.colors.lightBackground.s100,
      topBar: DigitalCertificateScaffoldTopBarWidget.defaultStyle(
        title: 'Escolha o local de agendamento',
        description: 'O local do agendamento é onde você vai fazer a emissão presencial do certificado digital.',
        icon: Icons.close,
        onBackPressed: _handleBack,
      ),
      content: DigitalCertificateScaffoldContentWidget(
        mediaQuery: MediaQuery.of(context),
        children: [
          DigitalCertificateRadioWidget(
            selectedIndex: selectedIndex ?? 0,
            onSelectionChanged: _onSelectionChanged,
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
