import 'package:flutter/material.dart';

import '../../../data/models/digital_certificate_model.dart';
import '../../../ui/widgets/base_digital_certificate_bottom_bar_widget.dart';
import '../../view_models/legal_person_viewmodel.dart';

class LegalPersonBottomBarWidget
    extends BaseDigitalCertificateBottomBarWidget<LegalPersonViewModel> {
  const LegalPersonBottomBarWidget({
    super.key,
    required super.viewModel,
  });

  @override
  DigitalCertificateModel get digitalCertificateModel =>
      viewModel.digitalCertificateModel;

  @override
  bool get isScheduleCommandRunning =>
      viewModel.scheduleDigitalCertificateCommand.isRunning;

  @override
  bool get isLoadCommandRunning => viewModel.loadCommand.isRunning;

  @override
  VoidCallback get onSchedulePressed =>
      viewModel.scheduleDigitalCertificateCommand.execute;

  @override
  String get scheduleButtonText => 'Fazer agendamento e-CNPJ';
}
