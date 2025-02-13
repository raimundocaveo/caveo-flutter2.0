import 'package:flutter/material.dart';

import '../../../api/routes/invoices_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class ResendEmailUseCaseProtocol {
  void execute({required int id, Success? success, Failure? failure});
}

class ResendEmailUseCase extends ResendEmailUseCaseProtocol {
  final InvoicesRoutesProtocol routes;

  ResendEmailUseCase({required this.routes});

  @override
  void execute({required int id, Success? success, Failure? failure}) {
    routes.resendEmail(
      id: id,
      success: (data) {
        debugPrint('Resend email success $data');

        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
