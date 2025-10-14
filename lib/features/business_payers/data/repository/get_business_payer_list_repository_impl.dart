import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/v2/async_http_client.dart';
import '../../ui/model/business_payer_item.dart';
import '../model/api_business_payer_item_dto.dart';
import 'get_business_payer_list_repository.dart';

final class GetBusinessPayerListRepositoryImpl
    implements GetBusinessPayerListRepository {
  final AsyncHttpClient httpClient;

  GetBusinessPayerListRepositoryImpl(this.httpClient);

  @override
  AsyncResult<List<BusinessPayerItem>> getBusinessPayers(
    GetBusinessPayerListRepositoryInput input,
  ) async {
    try {
      final response = await httpClient.get(
        '/general/enterprise/${input.enterpriseId}/payers',
        queryParameters: {
          'page': input.page,
          'pageSize': input.pageSize,
          'kind': input.payerKind?.value ?? PayerKind.business.value,
        },
      );

      return response.fold(
        (success) {
          final list = (success.data?['data'] as List? ?? [])
              .cast<Map<String, dynamic>>()
              .map((data) => ApiBusinessPayerItemDTO.fromJson(data).toDomain())
              .cast<BusinessPayerItem>()
              .toList();

          return Success(list);
        },
        (error) => Failure(error),
      );
    } on DioException catch (e) {
      return Failure(Exception('Failed to fetch business payers list: $e'));
    } on Object catch (e) {
      return Failure(Exception('Unexpected error: $e'));
    }
  }
}
