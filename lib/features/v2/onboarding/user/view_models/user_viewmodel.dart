import 'package:dio/dio.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

class UserViewModel {
  late final loadCommand = Command0(_handleLoad);

  AsyncResult<Unit> _handleLoad() async {
    try {
      // wait 3 seconds
      await Future.delayed(const Duration(seconds: 3));

      return const Success(unit);
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    }
  }
}
