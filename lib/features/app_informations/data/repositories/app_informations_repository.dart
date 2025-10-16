import 'package:result_dart/result_dart.dart';
import '../model/required_version_response.dart';

abstract interface class AppInformationsRepository {
  AsyncResult<RequiredVersionResponse> getRequiredVersion();
}
