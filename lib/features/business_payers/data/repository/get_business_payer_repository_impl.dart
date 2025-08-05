import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/v2/async_http_client.dart';
import '../../ui/model/business_payer_item.dart';
import '../model/api_business_payer_item_dto.dart';
import 'get_business_payer_repository.dart';

final class GetBusinessPayerRepositoryImpl
    implements GetBusinessPayerRepository {
  final AsyncHttpClient httpClient;

  GetBusinessPayerRepositoryImpl(this.httpClient);

  @override
  AsyncResult<List<BusinessPayerItem>> getBusinessPayers(
    GetBusinessPayerRepositoryInput input,
  ) async {
    try {
      final response = await httpClient.get(
        '/general/enterprise/${input.enterpriseId}/payers',
        queryParameters: {
          'page': input.page,
          'pageSize': input.pageSize,
        },
      );

      return response.fold(
        (success) => Success(
          success.data.map(
            (data) => ApiBusinessPayerItemDTO.fromJson(data).toDomain(),
          ),
        ),
        (error) => Failure(error),
      );
    } on Exception catch (_) {
      return Failure(Exception('Falha ao buscar a lista de clientes'));
    }
  }
}
