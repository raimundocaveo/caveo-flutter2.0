import 'package:result_dart/result_dart.dart';

import '../../ui/model/consult_enterprise.dart';

abstract class ConsultEnterpriseDataRepository {
  AsyncResult<ConsultEnterprise> consultEnterprise(String documentNumber);
}
