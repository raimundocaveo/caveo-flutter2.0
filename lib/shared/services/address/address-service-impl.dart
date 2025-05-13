import 'package:result_dart/result_dart.dart';
import 'package:result_dart/src/types.dart';

import '../v2/async_result_client.dart';
import 'address-service.dart';

class AddressServiceImpl implements AddressService {
  final AsyncResultClient client;
  AddressServiceImpl({
    required this.client,
  });

  @override
  AsyncResult<AddressServiceResponse> getAddress(String cep) async {
    try {
      final result = await client.get(
        'https://viacep.com.br/ws/$cep/json/',
      );

      if (result.isError()) {
        return Failure(
          Exception('Failed to fetch address:'),
        );
      }

      final data = result.getOrNull();

      if (data == null) {
        return Failure(
          Exception('Failed to fetch address: '),
        );
      }

      return Success(AddressServiceResponse.fromJson(data.data));
    } on Exception catch (e) {
      return Failure(
        Exception('Failed to fetch address: $e'),
      );
    }
  }
}
