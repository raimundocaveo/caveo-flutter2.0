import 'package:flutter/material.dart';

import '../../../api/routes/services_routes.dart';

import '../../../models/server_error.dart';
import '../../../shared/models/servico_model.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class DeleteServiceUseCaseProtocol {
  void execute({
    required Servico service,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  });
}

class DeleteServiceUseCase extends DeleteServiceUseCaseProtocol {
  final ServicesRoutesProtocol routes;
  DeleteServiceUseCase({required this.routes});

  @override
  void execute({
    required Servico service,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  }) {
    routes.deleteService(
      service: service,
      success: (_) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
      onComplete: onComplete,
    );
  }
}
