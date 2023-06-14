import '../../../api/routes/query_tools_routes.dart';
import '../../../models/company_data.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(CompanyData companyData);

abstract class GetCompanyDataUseCaseProtocol {
  void execute({required String companyNumberCnpj, Success? success, Failure? failure});
}

class GetCompanyDataUseCase extends GetCompanyDataUseCaseProtocol {
  final QueryToolsRoutesProtocol routes;

  GetCompanyDataUseCase({required this.routes});
  @override
  void execute({required String companyNumberCnpj, Success? success, Failure? failure}) {
    routes.getCompanyData(
        cnpj: companyNumberCnpj,
        success: (result) {
          try {
            success?.call(CompanyData.fromMap(result));
          } on Error catch (error) {
            failure?.call(error.asInternalError());
          }
        },
        failure: (error) {
          failure?.call(error.asServerError());
        });
  }
}
