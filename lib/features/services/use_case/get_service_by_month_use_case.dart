import '../../../api/routes/services_routes.dart';
import '../../../models/server_error.dart';
import '../models/monthly_service.dart';

typedef Success = void Function(List<MonthlyService> monthlyService);
typedef Failure = void Function(ServerError error);

abstract class GetServiceByMonthUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class GetServiceByMonthUseCase extends GetServiceByMonthUseCaseProtocol {
  final ServicesRoutes routes;

  GetServiceByMonthUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getAllServiceSeparatedByMonth(success: (result) {
      try {
        final service = List<MonthlyService>.from(
          result.map((service) => MonthlyService.fromMap(service)),
        );

        success?.call(service);
      } on Error catch (error) {
        failure?.call(error.asInternalError());
      }
    }, failure: (error) {
      failure?.call(error.asServerError());
    });
  }
}
