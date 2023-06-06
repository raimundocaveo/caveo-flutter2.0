import '../../../api/routes/query_tools_routes.dart';
import '../../../models/server_error.dart';
import '../../../models/zip_code.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(ZipCode zipCode);

abstract class GetZipCodeUseCaseProtocol {
  void execute({required String zipCode, Success? success, Failure? failure});
}

class GetZipCodeUseCase extends GetZipCodeUseCaseProtocol {
  final QueryToolsRoutesProtocol routes;

  GetZipCodeUseCase({required this.routes});
  @override
  void execute({required String zipCode, Success? success, Failure? failure}) {
    routes.getAddress(
        zipCode: zipCode,
        success: (result) {
          try {
            final zipCode = ZipCode.fromMap(result);
            success?.call(zipCode);
          } on Error catch (error) {
            failure?.call(error.asInternalError());
          }
        },
        failure: (error) {
          failure?.call(error.asServerError());
        });
  }
}
