import 'package:flutter/material.dart';

import '../../api/routes/profile_routes.dart';
import '../../support/utils/localize.dart';
import 'model/nps_arguments.dart';
import 'nps_view.dart';
import 'nps_view_model.dart';
import 'use_cases/send_nps_use_case.dart';

class NpsFactory {
  static const String route = '/nps';

  static StatefulWidget nps({
    required NpsArguments npsArguments,
  }) {
    final profileRoutes = ProfileRoutes();
    final sendNpsUseCase = SendNpsUseCase(routes: profileRoutes);
    final l10n = Localize.instance.l10n;
    final viewModel = NpsViewModel(
      l10n: l10n,
      npsArguments: npsArguments,
      sendNpsUseCase: sendNpsUseCase,
    );

    return NpsView(viewModel: viewModel);
  }
}
