import 'package:flutter/widgets.dart';

import '../../../api/routes/services_routes.dart';
import '../../../models/server_error.dart';
import '../../../shared/models/tipo_model.dart';

typedef Success = void Function(List<Tipo> serviceDuty);
typedef Failure = void Function(ServerError error);

abstract class GetServiceTypeDutyUseCaseProtocol {
  void execute({required String type, Success? success, Failure? failure, VoidCallback? onComplete});
}

class GetServiceTypeDutyUseCase extends GetServiceTypeDutyUseCaseProtocol {
  final ServicesRoutes routes;

  GetServiceTypeDutyUseCase({required this.routes});

  @override
  void execute({required String type, Success? success, Failure? failure, VoidCallback? onComplete}) {
    routes.getServiceType(
      type: type,
      success: (result) {
        try {
          final serviceDuty = Tipo.fromMaps(result);

          success?.call(serviceDuty);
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
