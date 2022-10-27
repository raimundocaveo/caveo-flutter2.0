import 'package:flutter/widgets.dart';

import '../../api/routes/client_routes.dart';
import '../../shared/models/cliente_model.dart';
import '../../support/enums/nav_client_flow.dart';
import '../../support/utils/localize.dart';
import 'select_client/select_client_view_controller.dart';
import 'select_client/select_client_view_model.dart';
import 'use_cases/get_all_clients_use_case.dart';

class ClientFlowFactory {
  static StatefulWidget selectClient({
    Function(Cliente)? onSelected,
    NavClientFlow? navigation,
    String? pageTitle,
  }) {
    final routes = ClientRoutes();
    final l10n = Localize.instance.l10n;
    final useCase = GetAllClientsUseCase(routes: routes);
    final viewModel = SelectClientViewModel(
      l10n: l10n,
      pageTitle: pageTitle ?? '',
      getAllClientUseCase: useCase,
      navClientFlow: navigation ?? NavClientFlow.clientSelect,
    );

    return SelectClientViewController(
      key: ValueKey(viewModel),
      viewModel: viewModel,
      onSelected: onSelected ?? (_) {},
    );
  }
}
