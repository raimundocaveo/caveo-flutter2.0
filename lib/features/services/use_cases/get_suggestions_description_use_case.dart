import 'package:flutter/widgets.dart';

import '../../../api/routes/services_routes.dart';
import '../../../models/server_error.dart';
import '../service_desciption/models/suggestion.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(List<Suggestion> suggestions);

abstract class GetSuggestionsDescriptionUseCaseProtocol {
  void execute({Success? success, Failure? failure, VoidCallback? onComplete});
}

class GetSuggestionsDescriptionUseCase extends GetSuggestionsDescriptionUseCaseProtocol {
  final ServicesRoutesProtocol routes;

  GetSuggestionsDescriptionUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure, VoidCallback? onComplete}) {
    routes.getSuggestionDescription(
      success: (result) {
        try {
          success?.call(Suggestion.fromMaps(result));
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
