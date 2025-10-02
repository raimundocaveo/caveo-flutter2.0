import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/v2/async_http_client.dart';
import 'to_be_received.dart';

class InvoiceToBeReceivedRepositoryImpl
    implements InvoiceToBeReceivedRepository {
  final AsyncHttpClient httpClient;
  InvoiceToBeReceivedRepositoryImpl({required this.httpClient});

  @override
  AsyncResult<Unit> fetchInvoicesToBeReceived() async {
    final result = await httpClient.get('/invoice/to-be-received');

    return const Success(unit);
  }
}
