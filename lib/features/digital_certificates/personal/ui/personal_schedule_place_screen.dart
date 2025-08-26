import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../ui/digital_certificate_schedule_place_screen.dart';
import '../view_models/personal_viewmodel.dart';

class PersonalSchedulePlaceScreen extends StatelessWidget {
  const PersonalSchedulePlaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<PersonalViewModel>();
    return DigitalCertificateSchedulePlaceScreen(viewModel: viewModel);
  }
}
