import 'package:flutter/widgets.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function(Map<String, dynamic> response);

typedef Failure = void Function(ServerError error);

abstract class GetProvisionedTaxesTotalUseCaseProtocol {
  void execute({
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  });
}

class GetProvisionedTaxesTotalUseCase
    extends GetProvisionedTaxesTotalUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetProvisionedTaxesTotalUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure, VoidCallback? onComplete}) {
    routes.getProvisionedTaxesTotal(
      success: (result) {
        success?.call(result);
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
      onComplete: () {
        onComplete?.call();
      },
    );
  }
}
