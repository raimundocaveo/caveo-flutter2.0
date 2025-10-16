import 'package:result_dart/result_dart.dart';

import '../../../shared/models/myself_model.dart';

abstract interface class UserStorage {
  AsyncResult<Myself> getMySelfData();
  AsyncResult<Unit> saveMySelfData(Myself user);
}
