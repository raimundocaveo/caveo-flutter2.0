import 'package:flutter/material.dart';

import '../../ui/base_digital_certificate_screen.dart';
import '../view_models/personal_viewmodel.dart';
import 'personal_options_screen.dart';
import 'personal_scheduled_screen.dart';
import 'widgets/personal_bottom_bar_widget.dart';

class PersonalScreen extends BaseDigitalCertificateScreen<PersonalViewModel> {
  const PersonalScreen({super.key});

  @override
  State<PersonalScreen> createState() => _PersonalScreenState();
}

class _PersonalScreenState extends BaseDigitalCertificateScreenState<
    PersonalViewModel, PersonalScreen> {
  @override
  String get screenTitle => 'Agendamento do certificado digital Pessoa Física';

  @override
  String get screenDescription =>
      'O certificado digital de pessoa física (e-CPF) é como uma identidade digital. Ele é necessário para abrir sua empresa.';

  @override
  Widget Function() get optionsScreenBuilder =>
      () => const PersonalOptionsScreen();

  @override
  Widget Function() get scheduledScreenBuilder =>
      () => const PersonalScheduledScreen();

  @override
  Widget Function(PersonalViewModel viewModel) get bottomBarBuilder =>
      (viewModel) => PersonalBottomBarWidget(viewModel: viewModel);
}
