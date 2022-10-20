import 'package:flutter/widgets.dart';

import '../../api/routes/client_routes.dart';
import '../../shared/models/cliente_model.dart';
import '../../support/utils/localize.dart';
import 'client_list/client_list_view_controller.dart';
import 'client_list/client_list_view_model.dart';
import 'select_client/select_client_view_controller.dart';
import 'select_client/select_client_view_model.dart';
import 'use_cases/get_all_clients_use_case.dart';

export './client_list/client_list_view_controller.dart';
export './select_client/select_client_view_controller.dart';

class ClientFlowFactory {
  static StatefulWidget clientList() {
    final routes = ClientRoutes();
    final l10n = Localize.instance.l10n;
    final useCase = GetAllClientsUseCase(routes: routes);
    final viewModel = ClientListViewModel(
      l10n: l10n,
      getAllClientUseCase: useCase,
    );

    return ClientListViewController(viewModel: viewModel);
  }

  static StatefulWidget selectClient({Function(Cliente)? onSelected, String? pageTitle, bool? isEditMode}) {
    final routes = ClientRoutes();
    final l10n = Localize.instance.l10n;
    final useCase = GetAllClientsUseCase(routes: routes);
    final viewModel = SelectClientViewModel(
      l10n: l10n,
      pageTitle: pageTitle ?? '',
      isEditMode: isEditMode ?? false,
      getAllClientUseCase: useCase,
    );

    return SelectClientViewController(
      viewModel: viewModel,
      onSelected: onSelected,
    );
  }
}
