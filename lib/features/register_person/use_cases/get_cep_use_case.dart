import '../../../api/routes/query_tools_routes.dart';
import '../../../models/cep.dart';
import '../../../models/server_error.dart';
//import '../../../api/routes/query_tools_routes.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(Cep cep);

abstract class GetCepUseCaseProtocol {
  void execute({required String cep, Success? success, Failure? failure});
}

class GetCepUseCase extends GetCepUseCaseProtocol {
  final QueryToolsRoutesProtocol routes;

  GetCepUseCase({required this.routes});
  @override
  void execute({required String cep, Success? success, Failure? failure}) {
    routes.getCep(
        cep: cep,
        success: (result) {
          try {
            final cep = Cep.fromMap(result);
            success?.call(cep);
          } on Error catch (error) {
            failure?.call(error.asInternalError());
          }
        },
        failure: (error) {
          failure?.call(error.asServerError());
        });
  }
}
