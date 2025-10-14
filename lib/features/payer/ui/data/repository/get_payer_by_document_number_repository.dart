import 'package:result_dart/result_dart.dart';
import '../models/payer_api_model.dart';

abstract class GetPayerByDocumentNumberRepository {
  AsyncResult<PayerAPIModel> execute(
    String documentNumber,
    String payerDocumentNumber,
  );
}
