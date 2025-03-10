import 'dart:async';

import '../../../api/routes/banking_routes.dart';
import '../models/pix_key_authorization_status.dart';
  
class PixKeyAuthorizationResponse {
  final String id;
  final PixKeyAuthorizationStatus status;

  PixKeyAuthorizationResponse({required this.id, required this.status});

  factory PixKeyAuthorizationResponse.fromJson(Map<String, dynamic> json) {
    return PixKeyAuthorizationResponse(
      id: json['id'] as String,
      status: PixKeyAuthorizationStatusExtension.fromString(json['status'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'status': status.name,
    };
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
