import '../../api/routes/query_tools_routes.dart';
import '../../models/server_error.dart';
import '../../models/zip_code_query_model.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(ZipCodeQueryModel address);

abstract class ZipCodeQueryProtocol {
  void getAddress({required String zipCode, Success? success, Failure? failure});
}

class ZipCodeQuery extends ZipCodeQueryProtocol {
  final QueryToolsRoutesProtocol routes;

  ZipCodeQuery({required this.routes});

  @override
  void getAddress({required String zipCode, Success? success, Failure? failure}) {
    routes.getAddress(
      zipCode: zipCode,
      success: (result) {
        try {
          final address = ZipCodeQueryModel.fromMap(result);
          success?.call(address);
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
