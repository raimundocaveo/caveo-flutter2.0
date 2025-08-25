import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../support/extensions/general_extensions.dart';
import '../../data/models/digital_certificate_place.dart';
import '../../ui/digital_certificate_radio/digital_certificate_radio_options.dart';
import '../../ui/digital_certificate_radio/digital_certificate_radio_widget.dart';
import '../../ui/digital_certificate_scaffold_bottom_bar_widget.dart';
import '../../ui/digital_certificate_scaffold_content_widget.dart';
import '../../ui/digital_certificate_scaffold_top_bar_widget.dart';
import '../../ui/digital_certificate_scaffold_widget.dart';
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

  @override
  void initState() {
    super.initState();

    viewModel = Provider.of<PersonalViewModel>(context, listen: false);
    viewModel.loadDigitalCertificatePlacesCommand.addListener(_listenableLoad);
    viewModel.loadDigitalCertificatePlacesCommand.execute();
  }

  @override
  void dispose() {
    viewModel.loadDigitalCertificatePlacesCommand.removeListener(_listenableLoad);
    super.dispose();
  }

  Future<void> _listenableLoad() async {
    if (viewModel.digitalCertificatePlaces.isNotEmpty) {
      setState(() {
        _selectedId = viewModel.digitalCertificateModel.place?.id;
      });
    }
  }

  void _handleConfirm() {
    if (_selectedId == null) {
      return;
    }

    final place = viewModel.digitalCertificatePlaces.firstWhere((o) => o.id == _selectedId);

    viewModel.updatePlace(DigitalCertificatePlace(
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
    final viewModel = context.watch<PersonalViewModel>();

    final options = viewModel.digitalCertificatePlaces.map((place) {
      return DigitalCertificateRadioOption(
        id: place.id,
        distance: place.distance,
        address: place.address,
        isRecommended: place.isRecommended
      ); 
    }).toList();

    return DigitalCertificateScaffoldWidget(
      onRefresh: viewModel.loadDigitalCertificatePlacesCommand.execute,
      appBarBackgroundColor: Tokens.colors.lightBackground.s100,
      topBar: DigitalCertificateScaffoldTopBarWidget.defaultStyle(
        title: 'Escolha o local de agendamento',
        description: 'O local do agendamento é onde você vai fazer a emissão presencial do certificado digital.',
        icon: Icons.close,
        onBackPressed: _handleBack,
      ),
      content: DigitalCertificateScaffoldContentWidget(
        mediaQuery: MediaQuery.of(context),
        isLoading: viewModel.loadDigitalCertificatePlacesCommand.isRunning,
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
          isDisabled: viewModel.loadDigitalCertificatePlacesCommand.isRunning || _selectedId.isNull()
        ),
      ),
    );
  }
}
