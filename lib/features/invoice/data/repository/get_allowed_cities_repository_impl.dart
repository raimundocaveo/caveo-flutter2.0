import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/v2/async_http_client.dart';
import '../../model/allowed_cities_api_model.dart';
import '../mappers/allowed_cities_mapper.dart';
import 'get_allowed_cities_repository.dart';

class GetAllowedCitiesRepositoryImpl implements GetAllowedCitiesRepository {
  final AsyncHttpClient _httpClient;

  GetAllowedCitiesRepositoryImpl(this._httpClient);

  @override
  AsyncResult<GetAllowedCitiesOutputRepository> getAllowedCities(
    String documentNumber,
  ) async {
    final response =
        await _httpClient.get('/city/allow-change/$documentNumber');

    try {
      return response.fold(
        (res) => Success(
          AllowedCitiesAPIModel.fromJson(res.data).toOutput(),
        ),
        (err) => Failure(Exception('Failed to fetch allowed cities')),
      );
    } on Exception catch (e) {
      return Failure(Exception('Failed to parse response: $e'));
    } on Object catch (e) {
      return Failure(Exception('Unexpected error: $e'));
    }
  }
}
