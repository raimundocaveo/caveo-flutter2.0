import 'package:result_dart/result_dart.dart';

abstract class IssueInvoiceUseCase {
  AsyncResult<Unit> execute();
}
