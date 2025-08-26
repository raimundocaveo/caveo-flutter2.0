import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
import '../../../support/extensions/general_extensions.dart';
import '../data/models/digital_certificate_place.dart';
import '../view_models/base_digital_certificate_viewmodel.dart';
import 'digital_certificate_radio/digital_certificate_radio_options.dart';
import 'digital_certificate_radio/digital_certificate_radio_widget.dart';
import 'digital_certificate_scaffold_bottom_bar_widget.dart';
import 'digital_certificate_scaffold_content_widget.dart';
import 'digital_certificate_scaffold_top_bar_widget.dart';
import 'digital_certificate_scaffold_widget.dart';

class DigitalCertificateSchedulePlaceScreen extends StatefulWidget {
  const DigitalCertificateSchedulePlaceScreen({
    super.key,
    required this.viewModel,
  });

  final BaseDigitalCertificateViewModel viewModel;

  @override
  State<DigitalCertificateSchedulePlaceScreen> createState() =>
      _DigitalCertificateSchedulePlaceScreenState();
}

class _DigitalCertificateSchedulePlaceScreenState
    extends State<DigitalCertificateSchedulePlaceScreen> {
  int? _selectedId;

  @override
  void initState() {
    super.initState();
    widget.viewModel.loadDigitalCertificatePlacesCommand
        .addListener(_listenableLoad);
    widget.viewModel.loadDigitalCertificatePlacesCommand.execute();
  }

  @override
  void dispose() {
    widget.viewModel.loadDigitalCertificatePlacesCommand
        .removeListener(_listenableLoad);
    super.dispose();
  }

  Future<void> _listenableLoad() async {
    if (widget.viewModel.digitalCertificatePlaces.isNotEmpty) {
      setState(() {
        _selectedId = widget.viewModel.digitalCertificateModel.place?.id;
      });
    }
  }

  void _handleConfirm() {
    if (_selectedId == null) return;

    final place = widget.viewModel.digitalCertificatePlaces
        .firstWhere((o) => o.id == _selectedId);

    widget.viewModel.updatePlace(DigitalCertificatePlace(
      id: place.id,
      address: place.address,
      distance: place.distance,
    ));

    Navigator.pop(context, true);
  }

  void _handleBack() => Navigator.pop(context, false);

  void _onSelectionChanged(int id, DigitalCertificateRadioOption option) {
    setState(() => _selectedId = id);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.viewModel,
      builder: (context, child) {
        final options = widget.viewModel.digitalCertificatePlaces.map((place) {
          return DigitalCertificateRadioOption(
              id: place.id,
              distance: place.distance,
              address: place.address,
              isRecommended: place.isRecommended);
        }).toList();

        return DigitalCertificateScaffoldWidget(
          onRefresh:
              widget.viewModel.loadDigitalCertificatePlacesCommand.execute,
          appBarBackgroundColor: Tokens.colors.lightBackground.s100,
          topBar: DigitalCertificateScaffoldTopBarWidget.defaultStyle(
            title: 'Escolha o local de agendamento',
            description:
                'O local do agendamento é onde você vai fazer a emissão presencial do certificado digital.',
            icon: Icons.close,
            onBackPressed: _handleBack,
          ),
          content: DigitalCertificateScaffoldContentWidget(
            mediaQuery: MediaQuery.of(context),
            isLoading:
                widget.viewModel.loadDigitalCertificatePlacesCommand.isRunning,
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
                isDisabled: widget.viewModel.loadDigitalCertificatePlacesCommand
                        .isRunning ||
                    _selectedId.isNull()),
          ),
        );
      },
    );
  }
}
