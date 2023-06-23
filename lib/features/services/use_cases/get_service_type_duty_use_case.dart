import '../../../api/routes/services_routes.dart';
import '../../../models/server_error.dart';
import '../models/medical_duty.dart';

typedef Success = void Function(List<MedicalDuty> serviceDuty);
typedef Failure = void Function(ServerError error);

abstract class GetServiceTypeDutyUseCaseProtocol {
  void execute({required int type, Success? success, Failure? failure});
}

class GetServiceTypeDutyUseCase extends GetServiceTypeDutyUseCaseProtocol {
  final ServicesRoutes routes;

  GetServiceTypeDutyUseCase({required this.routes});

  @override
  void execute({required int type, Success? success, Failure? failure}) {
    routes.getServiceType(
      type: type,
      success: (result) {
        try {
          final serviceDuty = List<MedicalDuty>.from(
            result.map((service) => MedicalDuty.fromMap(service)),
          );

          success?.call(serviceDuty);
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
