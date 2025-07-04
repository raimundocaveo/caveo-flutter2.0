import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../ui/digital_certificate_radio/digital_certificate_radio_options.dart';
import '../../ui/digital_certificate_radio/digital_certificate_radio_widget.dart';
import '../../ui/digital_certificate_scaffold_bottom_bar_widget.dart';
import '../../ui/digital_certificate_scaffold_content_widget.dart';
import '../../ui/digital_certificate_scaffold_top_bar_widget.dart';
import '../../ui/digital_certificate_scaffold_widget.dart';
import '../domain/models/digital_certificate_personal_model.dart';
import '../view_models/personal_viewmodel.dart';

class PersonalSchedulePlaceScreen extends StatefulWidget {
  const PersonalSchedulePlaceScreen({
    super.key,
  });

  @override
  State<PersonalSchedulePlaceScreen> createState() => _PersonalSchedulePlaceScreenState();
}

class _PersonalSchedulePlaceScreenState extends State<PersonalSchedulePlaceScreen> {
  late PersonalViewModel viewModel;

  int? _selectedId;

  final options = [
    DigitalCertificateRadioOption(
      id: 1,
      distance: 'À 2.5 km de você',
      address: 'R. Funchal, 263 - Vila Olímpia, São Paulo - SP, 04551-060',
      isRecommended: true,
    ),
    DigitalCertificateRadioOption(
      id: 2,
      distance: 'À 8 km de você',
      address: 'Travessa São Manuel - Sapopemba, São Paulo - SP, 03276-112',
    ),
    DigitalCertificateRadioOption(
      id: 3,
      distance: 'À 12 km de você',
      address: 'Rua Antônio Esper - Jardim São Luís, São Paulo - SP, 05844-010',
    ),
  ];

  @override
  void initState() {
    super.initState();

    viewModel = Provider.of<PersonalViewModel>(context, listen: false);

    _selectedId = viewModel.digitalCertificatePersonalModel.place?.id;
  }

  void _handleConfirm() {
    if (_selectedId == null) {
      return;
    }

    final place = options.firstWhere((o) => o.id == _selectedId);

    viewModel.updatePlace(Place(
      id: place.id,
      address: place.address,
      distance: place.distance,
    ));

    Navigator.pop(context, true);
  }

  void _handleBack() {
    Navigator.pop(context, false);
  }

  void _onSelectionChanged(int id, DigitalCertificateRadioOption option) {
    setState(() {
      _selectedId = id;
    });
  }

  @override
  Widget build(BuildContext context) {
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
            selectedId: _selectedId,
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
