import 'package:flutter/widgets.dart';

import '../../../api/routes/services_routes.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function();

abstract class DeleteSuggestionDescriptionUseCaseProtocol {
  void execute({required String id, Success? success, Failure? failure, VoidCallback? onComplete});
}

class DeleteSuggestionsDescriptionUseCase extends DeleteSuggestionDescriptionUseCaseProtocol {
  final ServicesRoutesProtocol routes;

  DeleteSuggestionsDescriptionUseCase({required this.routes});

  @override
  void execute({required String id, Success? success, Failure? failure, VoidCallback? onComplete}) {
    routes.deleteSuggestionDescription(
      id: id,
      success: (_) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
      onComplete: onComplete,
    );
  }
}
