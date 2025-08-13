import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/v2/async_http_client.dart';
import '../../../Personal_payers/ui/model/Personal_payer_item.dart';
import '../model/api_personal_payer_item_dto.dart';
import 'get_personal_payer_repository.dart';

final class GetPersonalPayerRepositoryImpl
    implements GetPersonalPayerRepository {
  final AsyncHttpClient httpClient;

  GetPersonalPayerRepositoryImpl(this.httpClient);

  @override
  AsyncResult<List<PersonalPayerItem>> getPersonalPayers(
    GetPersonalPayerRepositoryInput input,
  ) async {
    try {
      final response = await httpClient.get(
        '/general/enterprise/${input.enterpriseId}/payers',
        queryParameters: {
          'page': input.page,
          'pageSize': input.pageSize,
          'kind': 'PF',
        },
      );

      return response.fold(
        (success) {
          final list = (success.data?['data'] as List<dynamic>?)
                  ?.map((data) =>
                      ApiPersonalPayerItemDTO.fromJson(data).toDomain())
                  .toList() ??
              [];

          return Success(list);
        },
        (error) => Failure(error),
      );
    } on DioException catch (e) {
      return Failure(Exception('Failed to fetch Personal payers list: $e'));
    } on Object catch (e) {
      return Failure(Exception('Unexpected error: $e'));
    }
  }
}
