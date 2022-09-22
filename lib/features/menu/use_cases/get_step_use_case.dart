import 'package:flutter/foundation.dart';

import '../../../api/routes/registration_routes.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(int step);

abstract class GetStepUseCaseProtocol {
  void execute({Success success, Failure failure});
}

class GetStepUseCase extends GetStepUseCaseProtocol {
  final RegistrationRoutesProtocol routes;

  GetStepUseCase({@required this.routes});

  @override
  void execute({Success success, Failure failure}) {
    routes.getStep(
      success: (result) {
        try {
          success?.call(result);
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
