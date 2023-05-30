import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../../api/routes/client_routes.dart';
import '../../shared/models/cliente_model.dart';
import '../../support/enums/nav_client_flow.dart';
import '../../support/utils/constants.dart';
import '../../support/utils/localize.dart';
import 'client_details/client_details_view_controller.dart';
import 'client_details/client_details_view_model.dart';
import 'edit_client/edit_client_view_controller.dart';
import 'edit_client/edit_client_view_model.dart';
import 'select_client/select_client_view_controller.dart';
import 'select_client/select_client_view_model.dart';
import 'select_hospital/select_hospital_view_controller.dart';
import 'select_hospital/select_hospital_view_model.dart';
import 'use_cases/delete_client_use_case.dart';
import 'use_cases/get_all_clients_use_case.dart';
import 'use_cases/get_all_hospitals_use_case.dart';
import 'use_cases/update_client_use_case.dart';

class ClientFlowFactory {
  static const selectHospitalRoute = '/select_hospital';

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
      pageTitle: pageTitle ?? Localize.instance.l10n.clientsLabel,
      getAllClientUseCase: useCase,
      navClientFlow: navigation ?? NavClientFlow.clientDetail,
    );

    final key = kDebugMode ? UniqueKey() : null;

    return SelectClientViewController(
      key: key,
      viewModel: viewModel,
      onSelected: onSelected ?? (_) {},
    );
  }

  static StatefulWidget clientDetails({required Cliente client}) {
    final routes = ClientRoutes();
    final l10n = Localize.instance.l10n;
    final useCase = DeleteClientUseCase(routes: routes);
    final viewModel = ClientDetailsViewModel(
      l10n: l10n,
      client: client,
      deleteClienteUseCase: useCase,
    );

    final key = kDebugMode ? UniqueKey() : null;

    return ClientDetailsViewController(
      key: key,
      viewModel: viewModel,
    );
  }

  static StatefulWidget editClient({required Cliente client}) {
    final routes = ClientRoutes();
    final l10n = Localize.instance.l10n;
    final useCase = UpdateClientUseCase(routes: routes);

    final viewModel = EditClientViewModel(
      l10n: l10n,
      client: client,
      updateClienteUseCase: useCase,
    );

    final key = kDebugMode ? UniqueKey() : null;

    return EditClientViewController(
      key: key,
      viewModel: viewModel,
    );
  }

  static StatefulWidget selectHospital() {
    final routes = ClientRoutes();
    final l10n = Localize.instance.l10n;
    final getAllHospitalUseCase = GetAllHospitalsUseCase(routes: routes);

    final viewModel = SelectHospitalViewModel(getAllHospitalsUseCase: getAllHospitalUseCase);

    return SelectHospitalViewController(key: Constants.debugUniqueKey, viewModel: viewModel);
  }
}
