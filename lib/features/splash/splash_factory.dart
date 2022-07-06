import 'package:flutter/material.dart';

import '../../api/routes/force_update_routes.dart';
import 'splash/splash_view_controller.dart';
import 'splash/splash_view_model.dart';
import 'use_cases/force_update_use_case.dart';

export 'splash/splash_view_controller.dart';

class SplashFactory {
  static StatefulWidget splash() {
    final routes = ForceUpdateRoutes();
    final useCase = ForceUpdateUseCase(routes: routes);
    final viewModel = SplashViewModel(forceUpdateUseCase: useCase);

    return SplashViewController(viewModel: viewModel);
  }
}
