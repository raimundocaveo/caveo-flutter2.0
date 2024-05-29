import 'package:flutter/material.dart';

import '../../api/routes/profile_routes.dart';
import 'nps_view.dart';
import 'nps_view_model.dart';
import 'use_cases/send_nps_use_case.dart';

class NpsFactory {
  static const String route = '/nps';

  static StatefulWidget nps() {
    final profileRoutes = ProfileRoutes();
    final sendNpsUseCase = SendNpsUseCase(routes: profileRoutes);
    final viewModel = NpsViewModel(sendNpsUseCase: sendNpsUseCase);

    return NpsView(viewModel: viewModel);
  }
}
