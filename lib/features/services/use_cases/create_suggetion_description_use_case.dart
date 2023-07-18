import 'package:flutter/widgets.dart';

import '../../../api/routes/services_routes.dart';
import '../../../models/server_error.dart';
import '../service_desciption/models/suggestion.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(Suggestion suggestion);

abstract class CreateSuggestionDescriptionUseCaseProtocol {
  void execute({required String suggestion, Success? success, Failure? failure, VoidCallback? onComplete});
}

class CreateSuggetionDescriptionUseCase extends CreateSuggestionDescriptionUseCaseProtocol {
  final ServicesRoutesProtocol routes;

  CreateSuggetionDescriptionUseCase({required this.routes});

  @override
  void execute({required String suggestion, Success? success, Failure? failure, VoidCallback? onComplete}) {
    routes.createSuggestionDescription(
      suggestion: suggestion,
      success: (result) {
        try {
          success?.call(Suggestion.fromMap(result));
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
