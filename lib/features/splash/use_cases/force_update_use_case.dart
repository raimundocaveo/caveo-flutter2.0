import 'package:flutter/foundation.dart';

import '../../../api/routes/force_update_routes.dart';
import '../../../models/minimum_version.dart';

typedef Failure = void Function(String error);
typedef Success = void Function(MinimumVersion minimumVersion);

abstract class ForceUpdateUseCaseProtocol {
  void execute({Success success, Failure failure});
}

class ForceUpdateUseCase extends ForceUpdateUseCaseProtocol {
  ForceUpdateRoutesProtocol routes;

  ForceUpdateUseCase({@required this.routes});

  @override
  void execute({Success success, Failure failure}) {
    routes.getMinimumVersion(
      success: (result) {
        final forceUpdate = MinimumVersion.fromMap(result);
        success?.call(forceUpdate);
      },
      failure: (error) {
        failure?.call(error.message);
      },
    );
  }
}
