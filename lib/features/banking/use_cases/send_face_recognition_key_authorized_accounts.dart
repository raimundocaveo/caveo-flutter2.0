import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../api/routes/banking_routes.dart';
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
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data['message'] as String? ?? 'Erro ao realizar o reconhecimento facial';
      debugPrint('DioException: $message');
      await Sentry.captureException(e, stackTrace: stackTrace);
      return FaceRecognitionResponse(id: '', status: 'error');
    }
  }
}
