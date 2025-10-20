import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart' as kyc;
import 'package:sentry_flutter/sentry_flutter.dart';


import 'package:uuid/uuid.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../api/routes/profile_routes.dart';
import '../../../qitech_keys.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/extensions/general_extensions.dart';
import '../models/pix_key_authorization_status.dart';
import '../use_cases/check_authorized_pix_key_use_case.dart';
import '../use_cases/get_user_profile_use_case.dart';
import '../use_cases/send_face_recognition_key_authorized_accounts.dart';
import 'pix_key_registration_view_controller.dart';

class PixKeyRegistrationViewModel extends PixKeyRegistrationProtocol {
  @override
  final String pixKey;

  final String documentNumber;
  late final num total;
  
  final GetUserProfileUseCase getProfileUseCase;
  final GetPixKeyIsAuthorizedUseCase getPixKeyIsAuthorizedUseCase;

  PixKeyRegistrationViewModel({ 
    required this.pixKey,
    required this.documentNumber,
    required this.getProfileUseCase,
    required this.getPixKeyIsAuthorizedUseCase,
    required this.total,
  });
  
  @override
  final LoadingNotifier loadingNotifier = LoadingNotifier();

  PixKeyAuthorizationStatus _pixKeyAuthorizationStatus = PixKeyAuthorizationStatus.pending;

  @override
  PixKeyAuthorizationStatus get pixKeyAuthorizationStatus => _pixKeyAuthorizationStatus;

  @override
  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  @override
  bool get isFaceRecognitionLoading => loadingNotifier.getLoadingState('face_recognition_loader');

  Timer? _poolingTimerKycProcessStatus;
  final int _poolingIntervalForKycProcessStatus = 10;

  @override
  Future<void> reloadData() async {
    await loadContent();
  }

  @override
  Future<void> loadContent() async {
    loadingNotifier.setLoadingState('page_loader', true);

    // wait 3 seconds
    await Future.delayed(const Duration(seconds: 3));

    try {
      final response = await getPixKeyIsAuthorizedUseCase.execute(pixKey: pixKey);

      _pixKeyAuthorizationStatus = response.status;
      
      // starts polling
      await startPoolingForKycProccessId(kycProcessId: response.id);
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data['message'] as String? ?? 'Erro ao carregar o status da conta';
      debugPrint('DioException: $message');
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace); 
    } finally {
      loadingNotifier.setLoadingState('page_loader', false);
    }
  }

  Future<void> startPoolingForKycProccessId({
    required String kycProcessId
  }) async {
    _poolingTimerKycProcessStatus = Timer.periodic(Duration(seconds: _poolingIntervalForKycProcessStatus), (timer) async {
      final response = await getPixKeyIsAuthorizedUseCase.execute(pixKey: pixKey);

      _pixKeyAuthorizationStatus = response.status;

      notifyListeners();

      if (response.status == PixKeyAuthorizationStatus.authorized) {
        cancelPolling();
      }
    });
  }

  @override
  void cancelPolling() {
    _poolingTimerKycProcessStatus?.cancel();
  }

  @override
  void didTapApprovedAccountAction() {
    onAuthorizedPress?.call(
      pixKey: pixKey,
      documentNumber: documentNumber,
      total: total,
    );
  }

  @override
  Future<void> retryFaceRecognition() async {
    loadingNotifier.setLoadingState('face_recognition_loader', true);

    try {
      final sessionId = const Uuid().v4();

      final user = await GetUserProfileUseCase(routes: ProfileRoutes()).execute();

      if (user.cpf.isNull() || user.cpf == null) {
        throw Exception('CPF is null');
      }

      final qitechDeviceScanPlugin = kyc.FlutterKycQitech();

      await qitechDeviceScanPlugin.startDeviceScan(
        QitechApiKeys.deviceScanKey,
        user.cpf ?? '', 
        sessionId, 
        sessionId, 
        'DEVICE_SCAN_AUTHORIZED_ACCOUNT_REGISTRATION', 
        QiTechEnvironmentKeys.deviceScanEnvironment,
        );

      final kycPlugin = kyc.FlutterKycQitech();

      final rawResponse = await kycPlugin.startFaceRecon(
        QitechApiKeys.faceReconKeyAccountAuthorization,
        sessionId,
        '#FFFFFF',
        '#0052CC',
        QiTechEnvironmentKeys.faceReconEnvironment,
        kyc.FaceReconAudioConfiguration.disable,
        true,
        true,
        true,
        true,
        user.cpf!,
      );

      if (rawResponse == null) {
        throw Exception('Face recon response is null');
      }

      final response = json.decode(rawResponse) as Map<String, dynamic>;

      final imageKey = response['image_key'] as String;
      
      final faceRecognitionRequest = await SendFaceRecognitionKeyAuthorizedAccountsUseCase(routes: BankingRoutes()).execute(
        faceRecognitionKey: imageKey, 
        sessionId: sessionId, 
        targetPixKey: pixKey,
      );
      
      _pixKeyAuthorizationStatus = faceRecognitionRequest.pixKeyAuthorizationStatus;
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data['message'] as String? ?? 'Erro ao realizar o reconhecimento facial';
    debugPrint('DioException: $message');
    debugPrintStack(stackTrace: stackTrace);
    await Sentry.captureException(e, stackTrace: stackTrace); 
    } finally {
      loadingNotifier.setLoadingState('face_recognition_loader', false);
    }
  }
}
