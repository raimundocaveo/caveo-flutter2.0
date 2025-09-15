import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/v2/async_http_client.dart';
import '../../ui/model/consult_enterprise.dart';
import '../mappers/api_consult_enterprise_dto.dart';
import '../model/api_consult_enteprise_data.dart';
import 'consult_enterprise_data_repository.dart';

class ConsultEnterpriseDataRepositoryImpl
    implements ConsultEnterpriseDataRepository {
  final AsyncHttpClient _httpClient;

  ConsultEnterpriseDataRepositoryImpl(this._httpClient);

  @override
  AsyncResult<ConsultEnterprise> consultEnterprise(
      String documentNumber) async {
    try {
      return await _httpClient
          .get('/general/integra-contador/consult/$documentNumber')
          .fold(
            (success) => Success(
              ApiConsultEnterpriseData.fromJson(success.data).toDTO(),
            ),
            (error) => Failure(
              Exception(error),
            ),
          );
    } on Exception catch (e) {
      return Failure(e);
    } on Object catch (e) {
      return Failure(Exception('Unexpected error: $e'));
    }
  }
}
