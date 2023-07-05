import 'package:flutter/material.dart';

import '../../api/routes/bank_data_routes.dart';
import '../../support/utils/constants.dart';
import 'extract/extract_view_controller.dart';
import 'extract/extract_view_model.dart';
import 'uses_case/extract_use_case.dart';

class ExtractFactory {
  static const route = '/bank_extract';

  static StatefulWidget extract() {
    final routes = BankDataRoutes();
    final useCase = BankDataUseCaseUseCase(routes: routes);

    final viewModel = ExtractViewModel(useCase: useCase);

    return ExtractViewController(
      viewModel: viewModel,
      key: Constants.debugUniqueKey,
    );
  }
}
