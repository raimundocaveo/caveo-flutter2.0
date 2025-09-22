import '../../../api/routes/query_tools_routes.dart';
import '../../../models/server_error.dart';
import '../models/state.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(List<State> state);

abstract class GetStatesUseCaseProtocol {
  void execute({
    Success? success,
    Failure? failure,
  });
}

class GetStatesUseCase extends GetStatesUseCaseProtocol {
  final QueryToolsRoutesProtocol routes;

  GetStatesUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getStates(
      success: (result) {
        try {
          success?.call(State.fromMaps(result));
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
