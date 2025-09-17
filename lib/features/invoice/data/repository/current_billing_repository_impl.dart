import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/v2/async_http_client.dart';
import 'current_billing_repository.dart';

class CurrentBillingRepositoryImpl implements CurrentBillingRepository {
  final AsyncHttpClient httpClient;

  CurrentBillingRepositoryImpl({required this.httpClient});

  @override
  AsyncResult<double> getCurrentBilling({required String documentNumber}) {
    return httpClient.get('/invoice/$documentNumber/current-billing').fold(
          (data) => Success(double.tryParse(data.toString()) ?? 0.0),
          (error) => Failure(error),
        );
  }
}
