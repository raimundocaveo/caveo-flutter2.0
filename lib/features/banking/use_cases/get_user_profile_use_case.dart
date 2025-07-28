import 'dart:async';

import '../../../api/routes/profile_routes.dart';
import '../../../shared/models/myself_model.dart';

abstract class GetUserProfileUseCaseProtocol {
  Future<Myself> execute();
}

class GetUserProfileUseCase extends GetUserProfileUseCaseProtocol {
  final ProfileRoutesProtocol routes;

  GetUserProfileUseCase({
    required this.routes,
  });

  @override
  Future<Myself> execute() async {
    final response = await routes.getProfileAsync();
    return Myself.fromJson(response);
  }
}
