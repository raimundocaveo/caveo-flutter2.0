import 'package:result_dart/result_dart.dart';

import '../models/payer_api_model.dart';

class GetPayerRepositoryInput {
  String payerId;

  GetPayerRepositoryInput({
    required this.payerId,
  });
}

abstract class GetPayerRepository {
  AsyncResult<PayerAPIModel> getPayer(
    GetPayerRepositoryInput input,
  );
}
