import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/v2/async_http_client.dart';
import '../../model/net_income_api_model.dart';
import '../mappers/net_income_mapper.dart';
import 'net_income_simulator.dart';

class NetIncomeSimulatorRepositoryImpl implements NetIncomeSimulatorRepository {
  final AsyncHttpClient httpClient;

  NetIncomeSimulatorRepositoryImpl(this.httpClient);

  @override
  AsyncResult<NetIncomeRepositoryOutputDTO> simulateNetIncome({
    required double total,
    required String documentNumber,
  }) async {
    try {
      final response = await httpClient.post(
        '/accounting/tax/$documentNumber/simulate',
        body: {
          'value': total,
        },
      );

      if (response.isError()) {
        return Failure(Exception('Failed to simulate net income'));
      }

      final result = response.getOrNull();

      if (result == null) {
        return Failure(Exception('No data received from the server'));
      }

      return Success(NetIncomeApiModel.fromJson(result.data).toRepositoryDTO());
    } on Exception catch (e) {
      return Failure(Exception('Failed to simulate net income: $e'));
    } on Object catch (e) {
      return Failure(Exception('Unexpected error: $e'));
    }
  }
}
