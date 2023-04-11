import 'package:flutter/material.dart';

import '../../support/utils/session_manager.dart';
import 'splash/splash_view_controller.dart';
import 'splash/splash_view_model.dart';

export 'splash/splash_view_controller.dart';

class SplashFactory {
  static const String route = '/splash';

  static StatefulWidget splash() {
    final sessionManager = SessionManager.instance;

    final viewModel = SplashViewModel(sessionManager: sessionManager);

    return SplashViewController(viewModel: viewModel);
  }
}
