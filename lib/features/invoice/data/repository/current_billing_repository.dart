import 'package:result_dart/result_dart.dart';

abstract class CurrentBillingRepository {
  AsyncResult<double> getCurrentBilling({required String documentNumber});
}
