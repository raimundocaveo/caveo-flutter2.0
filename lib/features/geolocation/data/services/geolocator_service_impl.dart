import 'package:result_dart/result_dart.dart';

import '../../../../config/config_provider.dart';
import '../../../../shared/services/v2/async_http_client.dart';
import '../../domain/entity/location.dart';
import '../../domain/services/get_geolocation_service.dart';

class GeolocatorServiceImpl implements GetGeolocationService {
  final AsyncHttpClientPainelAdmin _httpClient;

  GeolocatorServiceImpl({
    required AsyncHttpClientPainelAdmin httpClient,
  }) : _httpClient = httpClient;

  @override
  AsyncResult<Location> getGeolocation() async {
    final ipAddress = await getIpInfo();

    final data = ipAddress.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar geolocalização'));
    }

    return Success(data);
  }

  AsyncResult<Location> getIpInfo() async {
    final response = await _httpClient.get(
        'https://ipinfo.io/json?token=${ConfigProvider.instance.ipInfoToken}');

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar geolocalização'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar geolocalização'));
    }

    return Success(Location.fromJson(data.data));
  }
}
