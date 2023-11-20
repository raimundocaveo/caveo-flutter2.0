import '../../../api/routes/query_tools_routes.dart';
import '../../../models/server_error.dart';
import '../models/city.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(List<City> cities);

abstract class GetCityByStateUseCaseProtocol {
  void execute({
    required String city,
    required String uf,
    Success? success,
    Failure? failure,
  });
}

class GetCityByStateUseCase extends GetCityByStateUseCaseProtocol {
  final QueryToolsRoutesProtocol routes;

  GetCityByStateUseCase({required this.routes});

  @override
  void execute({
    required String city,
    required String uf,
    Success? success,
    Failure? failure,
  }) {
    routes.getCity(
      uf: uf,
      city: city,
      success: (result) {
        try {
          success?.call(City.fromMaps(result));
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
