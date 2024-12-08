import 'package:flutter/widgets.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function(Map<String, dynamic> response);

typedef Failure = void Function(ServerError error);

abstract class GetPaidPaymentsSummaryUseCaseProtocol {
  void execute({
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  });
}

class GetPaidPaymentsSummaryUseCase
    extends GetPaidPaymentsSummaryUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetPaidPaymentsSummaryUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure, VoidCallback? onComplete}) {
    routes.getPaidPaymentsSummary(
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
