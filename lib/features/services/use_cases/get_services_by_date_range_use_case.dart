import 'package:flutter/material.dart';

import '../../../api/routes/services_routes.dart';
import '../../../models/date_range.dart';
import '../../../models/server_error.dart';
import '../../../shared/models/servico_model.dart';

typedef Success = void Function(List<Servico>);
typedef Failure = void Function(ServerError error);

abstract class GetServicesByDateRangeUseCaseProtocol {
  void execute({
    DateRange? dateRange,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  });
}

class GetServicesByDateRangeUseCase extends GetServicesByDateRangeUseCaseProtocol {
  final ServicesRoutes routes;
  GetServicesByDateRangeUseCase({required this.routes});

  @override
  void execute({DateRange? dateRange, Success? success, Failure? failure, VoidCallback? onComplete}) {
    routes.getServices(
        dateRange: dateRange,
        success: (result) {
          try {
            final services = result['services'];
            success?.call(Servico.fromMaps(services));
          } on Error catch (error) {
            failure?.call(error.asInternalError());
          }
        },
        failure: (error) {
          failure?.call(error.asServerError());
        },
        onComplete: onComplete);
  }
}
