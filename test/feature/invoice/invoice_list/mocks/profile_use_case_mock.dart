import 'package:caveo/features/profile/uses_cases/profile_use_case.dart';
import 'package:caveo/models/server_error.dart';
import 'package:caveo/shared/models/myself_model.dart';

class ProfileUseCaseMock implements ProfileUseCaseProtocol {
  ServerError? error;
  Myself? myself;

  @override
  void execute({Success? success, Failure? failure}) {
    if (error != null) return failure?.call(error!);
    if (myself != null) return success?.call(myself!);
  }
}
