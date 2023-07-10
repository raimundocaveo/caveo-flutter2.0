import 'package:flutter/widgets.dart';

import '../../../api/routes/services_routes.dart';
import '../../../models/server_error.dart';
import '../../../shared/models/tipo_model.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(List<Tipo> typeServiceList);

abstract class GetTypeServiceUseCaseProtocol {
  void execute({Success? success, Failure? failure, VoidCallback? onComplete});
}

class GetTypeServiceUseCase extends GetTypeServiceUseCaseProtocol {
  final ServicesRoutesProtocol routes;

  GetTypeServiceUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure, VoidCallback? onComplete}) {
    routes.getTypeService(
      success: (result) {
        try {
          final form = Tipo.fromMaps(result);
          success?.call(form);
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
