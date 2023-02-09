import 'package:caveo/features/menu/use_cases/stop_billing_use_case.dart';
import 'package:caveo/models/server_error.dart';

class StopBillingUseCaseMock implements StopBillingUseCaseProtocol {
  ServerError? error;

  @override
  void execute({required String id, Success? success, Failure? failure}) {
    if (error != null) return failure?.call(error!);
    success?.call();
  }
}
