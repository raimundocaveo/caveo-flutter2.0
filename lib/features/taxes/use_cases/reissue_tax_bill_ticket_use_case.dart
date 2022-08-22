import 'package:flutter/foundation.dart';

import '../../../api/routes/taxes_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class ReissueTaxBillTicketUseCaseProtocol {
  void execute({@required int taxId, Success success, Failure failure});
}

class ReissueTaxBillTicketUseCase extends ReissueTaxBillTicketUseCaseProtocol {
  final TaxesRoutesProtocol routes;

  ReissueTaxBillTicketUseCase({@required this.routes});

  @override
  void execute({@required int taxId, Success success, Failure failure}) {
    routes.reissueTaxBillTicket(
      taxId: taxId,
      success: (result) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
