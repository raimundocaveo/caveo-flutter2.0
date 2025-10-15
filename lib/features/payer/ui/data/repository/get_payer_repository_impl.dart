import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../../shared/services/v2/async_http_client.dart';
import '../models/payer_api_model.dart';
import 'get_payer_repository.dart';

final class GetPayerRepositoryImpl implements GetPayerRepository {
  final AsyncHttpClient httpClient;

  GetPayerRepositoryImpl(this.httpClient);

  @override
  AsyncResult<PayerAPIModel> getPayer(
    GetPayerRepositoryInput input,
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
      return Failure(Exception('Failed to fetch  payers list: $e'));
    } on Object catch (e) {
      return Failure(Exception('Unexpected error: $e'));
    }
  }
}
