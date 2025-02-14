import 'dart:async';

import '../../../api/routes/banking_routes.dart';

class FaceRecognitionResponse {
  final String id;
  final String status;

  FaceRecognitionResponse({required this.id, required this.status});

  factory FaceRecognitionResponse.fromJson(Map<String, dynamic> json) {
    return FaceRecognitionResponse(
      id: json['id'] ?? '',
      status: json['status'] ?? 'unknown',
    );
  }
}

abstract class SendFaceRecognitionKeyAuthorizedAccountsUseCaseProtocol {
  Future<FaceRecognitionResponse> execute({
    required String faceRecognitionKey,
    required String sessionId,
    required String targetPixKey,
  });
}

class SendFaceRecognitionKeyAuthorizedAccountsUseCase
    extends SendFaceRecognitionKeyAuthorizedAccountsUseCaseProtocol {
  final BankingRoutesProtocol routes;

  SendFaceRecognitionKeyAuthorizedAccountsUseCase({required this.routes});

  @override
  Future<FaceRecognitionResponse> execute({
    required String faceRecognitionKey,
    required String sessionId,
    required String targetPixKey,
  }) async {
    final response = await routes.sendFaceRecognitionKeyAuthorizedAccounts(
      faceRecognitionKey: faceRecognitionKey,
      sessionId: sessionId,
      targetPixKey: targetPixKey,
    );

    return FaceRecognitionResponse.fromJson(response);
  }
}
