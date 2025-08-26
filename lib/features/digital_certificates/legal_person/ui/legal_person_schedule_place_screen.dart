import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../ui/digital_certificate_schedule_place_screen.dart';
import '../view_models/legal_person_viewmodel.dart';

class LegalPersonSchedulePlaceScreen extends StatelessWidget {
  const LegalPersonSchedulePlaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<LegalPersonViewModel>();
    return DigitalCertificateSchedulePlaceScreen(viewModel: viewModel);
  }
}
