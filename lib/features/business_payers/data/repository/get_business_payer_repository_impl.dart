import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/v2/async_http_client.dart';
import '../../domain/business_payer_list.dart';
import 'package:result_dart/src/types.dart';

import '../model/business_payer_list_item_dto.dart';
import 'get_business_payer_repository.dart';

final class GetBusinessPayerRepositoryImpl
    implements GetBusinessPayerRepository {
  final AsyncHttpClient httpClient;

  GetBusinessPayerRepositoryImpl(this.httpClient);

  @override
  AsyncResult<BusinessPayerList> getBusinessPayers() {
    final response = httpClient.get('/business-payers');

    return response.fold(
      (success) => Success(
        BusinessPayerListItemDTO.fromJson(success.data).toDomain(),
      ),
      (error) => Failure(error),
    );
  }
}
