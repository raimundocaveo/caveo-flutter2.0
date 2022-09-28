import 'package:flutter/material.dart';

import '../../api/routes/graphic_routes.dart';
import 'graphic/graphic_view_controller.dart';
import 'graphic/graphic_view_model.dart';
import 'uses_case/graphic_use_case.dart';

class GraphicFactory {
  static StatefulWidget graphic() {
    final routes = GraphicRoutes();
    final useCase = GraphicUseCase(routes: routes);
    final viewModel = GraphicViewModel(useCase: useCase);

    return GraphicViewController(viewModel: viewModel);
  }
}
