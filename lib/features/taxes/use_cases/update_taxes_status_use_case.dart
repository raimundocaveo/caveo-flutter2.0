import 'package:flutter/foundation.dart';

import '../../../api/routes/taxes_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class UpdateTaxesStatusUseCaseProtocol {
  void execute({@required List<int> taxesIds, Success success, Failure failure});
}

class UpdateTaxesStatusUseCase extends UpdateTaxesStatusUseCaseProtocol {
  final TaxesRoutesProtocol routes;

  UpdateTaxesStatusUseCase({@required this.routes});

  @override
  void execute({@required List<int> taxesIds, Success success, Failure failure}) {
    routes.updateTaxesStatus(
      taxesIds: taxesIds,
      success: (result) {
        try {
          success?.call();
        } on Error catch (error) {
          failure?.call(error.asInternalError());
        }
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
