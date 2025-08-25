import 'package:flutter/material.dart';

import '../../ui/base_digital_certificate_screen.dart';
import '../view_models/legal_person_viewmodel.dart';
import 'legal_person_options_screen.dart';
import 'legal_person_scheduled_screen.dart';
import 'widgets/legal_person_bottom_bar_widget.dart';

class LegalPersonScreen
    extends BaseDigitalCertificateScreen<LegalPersonViewModel> {
  const LegalPersonScreen({super.key});

  @override
  State<LegalPersonScreen> createState() => _LegalPersonScreenState();
}

class _LegalPersonScreenState extends BaseDigitalCertificateScreenState<
    LegalPersonViewModel, LegalPersonScreen> {
  @override
  String get screenTitle =>
      'Agendamento do certificado digital Pessoa Jurídica';

  @override
  String get screenDescription =>
      'Para emitir notas fiscais, enviar declarações e assinar documentos da empresa, você vai precisar do certificado digital de pessoa jurídica (e-CNPJ).';

  @override
  Widget Function() get optionsScreenBuilder =>
      () => const LegalPersonOptionsScreen();

  @override
  Widget Function() get scheduledScreenBuilder =>
      () => const LegalPersonScheduledScreen();

  @override
  Widget Function(LegalPersonViewModel viewModel) get bottomBarBuilder =>
      (viewModel) => LegalPersonBottomBarWidget(viewModel: viewModel);
}
