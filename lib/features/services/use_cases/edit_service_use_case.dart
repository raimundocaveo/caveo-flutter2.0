import 'package:flutter/material.dart';

import '../../../api/routes/services_routes.dart';
import '../../../models/server_error.dart';
import '../../../shared/models/servico_model.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class EditServiceUseCaseProtocol {
  void execute({
    required Servico service,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  });
}

class EditServiceUseCase extends EditServiceUseCaseProtocol {
  final ServicesRoutesProtocol routes;
  EditServiceUseCase({required this.routes});

  @override
  void execute({
    required Servico service,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  }) {
    routes.editService(
      service: service,
      success: (_) {
        try {
          success?.call();
        } on Error catch (error) {
          failure?.call(error.asInternalError());
        }
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
      onComplete: onComplete,
    );
  }
}
