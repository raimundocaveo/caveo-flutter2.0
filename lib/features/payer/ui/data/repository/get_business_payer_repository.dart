import 'package:result_dart/result_dart.dart';

import '../models/payer_api_model.dart';

enum PayerKind {
  business('PJ');

  final String value;
  const PayerKind(this.value);
}

class GetBusinessPayerRepositoryInput {
  String payerId;

  GetBusinessPayerRepositoryInput({
    required this.payerId,
  });
}

abstract class GetBusinessPayerRepository {
  AsyncResult<PayerAPIModel> getBusinessPayer(
    GetBusinessPayerRepositoryInput input,
  );
}
