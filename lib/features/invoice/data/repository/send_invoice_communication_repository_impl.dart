import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/v2/async_http_client.dart';
import 'send_invoice_communication_repository.dart';

class SendInvoiceCommunicationRepositoryImpl
    implements SendInvoiceCommunicationRepository {
  final AsyncHttpClient _httpClient;

  SendInvoiceCommunicationRepositoryImpl(this._httpClient);

  @override
  AsyncResult<Unit> send(int invoiceId) async {
    final response =
        await _httpClient.post('/invoice/$invoiceId/send-communication');

    if (response.isError()) {
      return Failure(Exception('Failed to send invoice communication'));
    } else {
      return const Success(unit);
    }
  }
}
