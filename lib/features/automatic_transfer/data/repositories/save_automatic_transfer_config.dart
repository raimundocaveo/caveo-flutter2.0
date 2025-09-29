import 'package:result_dart/result_dart.dart';

abstract class SaveAutomaticTransferConfig {
  AsyncResult<Unit> update({required bool isEnabled});
}
