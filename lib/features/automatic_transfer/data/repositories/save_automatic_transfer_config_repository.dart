import 'package:result_dart/result_dart.dart';

abstract class SaveAutomaticTransferConfigRepository {
  AsyncResult<Unit> update({required bool isEnabled});
}
