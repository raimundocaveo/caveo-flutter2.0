import 'dart:async';

import 'package:dio/dio.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../core/domain/entities/logger_metadata.dart';
import '../../../shared/services/logger/logger_service.dart';
import '../models/pix_key_authorization_status.dart';

class FaceRecognitionResponse {
  final String id;
  final String status;

  FaceRecognitionResponse({required this.id, required this.status});

  factory FaceRecognitionResponse.fromJson(Map<String, dynamic> json) {
    return FaceRecognitionResponse(
      id: json['id'],
      status: json['status'],
    );
  }

  PixKeyAuthorizationStatus get pixKeyAuthorizationStatus {
    switch (status) {
      case 'pending':
        return PixKeyAuthorizationStatus.pending;
      case 'authorized':
        return PixKeyAuthorizationStatus.authorized;
      case 'error':
        return PixKeyAuthorizationStatus.error;
      default:
        return PixKeyAuthorizationStatus.error;
    }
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
    try {
      final response = await routes.sendFaceRecognitionKeyAuthorizedAccounts(
        faceRecognitionKey: faceRecognitionKey,
        sessionId: sessionId,
        targetPixKey: targetPixKey,
      );

      return FaceRecognitionResponse.fromJson(response);
    } on DioException catch (e) {
      LoggerService.error(
        'Erro ao realizar o reconhecimento facial',
        error: e,
        metadata: LoggerMetadata(
          resource: 'SendFaceRecognitionKeyAuthorizedAccountsUseCase',
          additionalData: {'action': 'execute'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao realizar o reconhecimento facial',
            'status_code': e.response?.statusCode,
            'stack_trace': e.stackTrace.toString(),
          },
        ),
      );
      return FaceRecognitionResponse(id: '', status: 'error');
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao realizar o reconhecimento facial',
        error: e,
        metadata: LoggerMetadata(
          resource: 'SendFaceRecognitionKeyAuthorizedAccountsUseCase',
          additionalData: {'action': 'execute'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return FaceRecognitionResponse(id: '', status: 'error');
    }
  }
}
