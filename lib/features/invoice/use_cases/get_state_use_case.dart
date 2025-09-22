import '../../../api/routes/query_tools_routes.dart';
import '../../../models/server_error.dart';
import '../models/state.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(State state);

abstract class GetStateUseCaseProtocol {
  void execute({
    required String uf,
    Success? success,
    Failure? failure,
  });
}

class GetStateUseCase extends GetStateUseCaseProtocol {
  final QueryToolsRoutesProtocol routes;

  GetStateUseCase({required this.routes});

  @override
  void execute({required String uf, Success? success, Failure? failure}) {
    routes.getStates(
      success: (result) {
        try {
          final states = State.fromMaps(result);

          final state = states.firstWhere((element) => element.uf == uf);
          success?.call(state);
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
