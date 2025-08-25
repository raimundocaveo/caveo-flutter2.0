import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../view_models/legal_person_viewmodel.dart';

class LegalPersonScheduledScreen extends StatefulWidget {
  const LegalPersonScheduledScreen({super.key});

  @override
  State<LegalPersonScheduledScreen> createState() =>
      _LegalPersonScheduledScreenState();
}

class _LegalPersonScheduledScreenState
    extends State<LegalPersonScheduledScreen> {
  late LegalPersonViewModel viewModel;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel = Provider.of<LegalPersonViewModel>(context, listen: false);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
