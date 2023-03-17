import 'dart:convert';

import '../../../api/routes/onboarding_routes.dart';
import '../../../models/server_error.dart';
import '../models/onboarding_form.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(OnboardingForm form);

abstract class GetCurrentFormUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class GetCurrentFormUseCase extends GetCurrentFormUseCaseProtocol {
  final OnboardingRoutesProtocol routes;

  GetCurrentFormUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getCurrentForm(
      success: (result) {
        try {
          final form = OnboardingForm.fromMap(json.decode(result['form']));
          success?.call(form);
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
