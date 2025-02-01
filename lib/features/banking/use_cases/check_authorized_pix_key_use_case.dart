import 'dart:async';

import '../../../api/routes/banking_routes.dart';

class PixKeyAuthorizationResponse {
  final bool isAuthorized;

  PixKeyAuthorizationResponse({required this.isAuthorized});

  factory PixKeyAuthorizationResponse.fromJson(Map<String, dynamic> json) {
    return PixKeyAuthorizationResponse(isAuthorized: json['isAuthorized'] as bool);
  }

  Map<String, dynamic> toJson() {
    return {'isAuthorized': isAuthorized};
  }
}

abstract class GetPixKeyIsAuthorizedUseCaseProtocol {
  Future<dynamic> execute({required String pixKey});
}

class GetPixKeyIsAuthorizedUseCase extends GetPixKeyIsAuthorizedUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetPixKeyIsAuthorizedUseCase({required this.routes});

  @override
  Future<PixKeyAuthorizationResponse> execute({required String pixKey}) async {
    final response = await routes.getPixKeyIsAuthorized(pixKey: pixKey);
    return PixKeyAuthorizationResponse.fromJson(response);
  }
}
