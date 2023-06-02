import 'package:flutter/material.dart';

import '../../../api/routes/client_routes.dart';
import '../../../models/client.dart';
import '../../../models/server_error.dart';

typedef Success = VoidCallback;
typedef Failure = void Function(ServerError error);

abstract class SavePersonUseCaseProtocol {
  void execute({required Client client, Success? success, Failure? failure});
}

class SavePersonUseCase extends SavePersonUseCaseProtocol {
  final ClientRoutesProtocol routes;

  SavePersonUseCase({required this.routes});
  @override
  void execute({required Client client, Success? success, Failure? failure}) {
    routes.createClient(
      client: client,
      success: (_) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
