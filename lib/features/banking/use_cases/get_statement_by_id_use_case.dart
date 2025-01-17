import 'package:flutter/widgets.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function(Map<String, dynamic> response);

typedef Failure = void Function(ServerError error);

abstract class GetStatementByIdUseCaseProtocol {
  void execute({
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
    required String statementId,
  });
}

class GetStatementByIdUseCase extends GetStatementByIdUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetStatementByIdUseCase({required this.routes});

  @override
  void execute(
      {Success? success,
      Failure? failure,
      VoidCallback? onComplete,
      required String statementId}) {
    routes.getStatementById(
      statementId: statementId,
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
