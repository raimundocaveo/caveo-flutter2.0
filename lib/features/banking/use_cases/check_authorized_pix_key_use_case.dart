import 'dart:async';

import '../../../api/routes/banking_routes.dart';
import '../models/pix_key_authorization_status.dart';
  
class PixKeyAuthorizationResponse {
  final PixKeyAuthorizationStatus status;

  PixKeyAuthorizationResponse({required this.status});

  factory PixKeyAuthorizationResponse.fromJson(Map<String, dynamic> json) {
    return PixKeyAuthorizationResponse(status: PixKeyAuthorizationStatusExtension.fromString(json['status'] as String));
  }

  Map<String, dynamic> toJson() {
    return {'status': status.name};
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
