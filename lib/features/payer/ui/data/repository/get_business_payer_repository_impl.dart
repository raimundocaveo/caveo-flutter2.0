import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../../shared/services/v2/async_http_client.dart';
import '../models/payer_api_model.dart';
import 'get_business_payer_repository.dart';

final class GetBusinessPayerRepositoryImpl
    implements GetBusinessPayerRepository {
  final AsyncHttpClient httpClient;

  GetBusinessPayerRepositoryImpl(this.httpClient);

  @override
  AsyncResult<PayerAPIModel> getBusinessPayer(
    GetBusinessPayerRepositoryInput input,
  ) async {
    try {
      final response = await httpClient.get(
        '/general/payer/${input.payerId}',
      );

      return response.fold(
        (success) {
          final item = PayerAPIModel.fromJson(success.data);

          return Success(item);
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
