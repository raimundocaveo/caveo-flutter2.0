import '../../../api/routes/services_routes.dart';
import '../../../models/server_error.dart';
import '../../../shared/models/servico_model.dart';
import '../../bank_data/use_cases/update_bank_data_use_case.dart';

abstract class CreateServiceUseCaseProtocol {
  void execute({required Servico service, Success? success, Failure? failure});
}

class CreateServiceUseCase extends CreateServiceUseCaseProtocol {
  final ServicesRoutesProtocol routes;
  CreateServiceUseCase({required this.routes});

  @override
  void execute({required Servico service, Success? success, Failure? failure}) {
    routes.createService(
      service: service,
      success: (result) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
