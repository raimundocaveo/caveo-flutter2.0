import 'package:result_dart/result_dart.dart';

class CheckPayerExistInputRepository {
  final String documentNumber;
  final String payerDocumentNumber;

  CheckPayerExistInputRepository({
    required this.documentNumber,
    required this.payerDocumentNumber,
  });
}

abstract class CheckPayerExistRepository {
  AsyncResult<Unit> canCreatePayer(CheckPayerExistInputRepository input);
}
