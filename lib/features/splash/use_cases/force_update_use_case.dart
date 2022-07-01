import 'package:flutter/foundation.dart';

import '../../../api/routes/force_update_routes.dart';
import '../../../models/force_update.dart';

typedef Failure = void Function(String error);
typedef Success = void Function(ForceUpdate result);

abstract class ForceUpdateUseCaseProtocol {
  void execute({@required Success success, @required Failure failure});
}

class ForceUpdateUseCase extends ForceUpdateUseCaseProtocol {
  ForceUpdateRoutes api;

  ForceUpdateUseCase({@required this.api});

  @override
  void execute({@required Success success, @required Failure failure}) {
    api.update(
      success: (result) {
        final forceUpdate = ForceUpdate.fromMap(result);
        success?.call(forceUpdate);
      },
      failure: (error) {
        failure?.call(error.message);
      },
    );
  }
}
