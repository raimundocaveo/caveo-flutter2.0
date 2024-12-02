import '../../../api/routes/query_tools_routes.dart';
import '../../../models/server_error.dart';
import '../models/city.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(City cities);

abstract class GetCityByIdUseCaseProtocol {
  void execute({
    required String cityId,
    Success? success,
    Failure? failure,
  });
}

class GetCityByIdUseCase extends GetCityByIdUseCaseProtocol {
  final QueryToolsRoutesProtocol routes;

  GetCityByIdUseCase({required this.routes});

  @override
  void execute({
    required String cityId,
    Success? success,
    Failure? failure,
  }) {
    routes.getCityById(
      cityId: cityId,
      success: (result) {
        try {
          success?.call(
            City.fromMap(result),
          );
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
