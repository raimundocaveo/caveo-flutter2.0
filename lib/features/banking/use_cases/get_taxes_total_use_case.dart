import 'package:flutter/widgets.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function(Map<String, dynamic> response);

typedef Failure = void Function(ServerError error);

abstract class GetTaxesTotalUseCaseProtocol {
  void execute({
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  });
}

class GetTaxesTotalUseCase extends GetTaxesTotalUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetTaxesTotalUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure, VoidCallback? onComplete}) {
    routes.getTaxesTotal(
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
