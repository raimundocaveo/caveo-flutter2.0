import 'package:result_dart/result_dart.dart';

import '../../../../../shared/services/v2/async_http_client.dart';
import '../../model/invoice_to_receive_dto.dart';
import '../to_be_received_repository.dart';

class InvoiceToBeReceivedRepositoryImpl
    implements InvoiceToBeReceivedRepository {
  final AsyncHttpClient httpClient;
  InvoiceToBeReceivedRepositoryImpl({required this.httpClient});

  @override
  AsyncResult<List<InvoiceToReceiveDTO>> fetchInvoicesToBeReceived() async {
    final result = await httpClient.get('/invoice/to-be-received');

    return result.fold(
      (data) => Success(InvoiceToReceiveDTO.listFromJson(data.data)),
      (error) => Failure(error),
    );
  }
}
