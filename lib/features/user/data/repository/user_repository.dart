import 'package:result_dart/result_dart.dart';

import '../../../../shared/models/myself_model.dart';

abstract class UserRepository {
  AsyncResult<Myself> getMyself();
}
