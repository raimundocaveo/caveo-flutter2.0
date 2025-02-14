import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart' as kyc;
import 'package:qitech_device_scan/qitech_device_scan.dart' as device_scan;
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:uuid/uuid.dart';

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
  
  final GetUserProfileUseCase getProfileUseCase;
  final SendFaceRecognitionKeyAuthorizedAccountsUseCase sendFaceRecognitionKeyAuthorizedAccountsUseCase;
  final GetPixKeyIsAuthorizedUseCase getPixKeyIsAuthorizedUseCase;

  PixKeyRegistrationViewModel({ 
    required this.pixKey,
    required this.documentNumber,
    required this.getProfileUseCase,
    required this.sendFaceRecognitionKeyAuthorizedAccountsUseCase,
    required this.getPixKeyIsAuthorizedUseCase,
  });
  
  @override
  final LoadingNotifier loadingNotifier = LoadingNotifier();

  PixKeyAuthorizationStatus _pixKeyAuthorizationStatus = PixKeyAuthorizationStatus.notAuthorized;

  @override
  PixKeyAuthorizationStatus get pixKeyAuthorizationStatus => _pixKeyAuthorizationStatus;

  @override
  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  @override
  bool get isFaceRecognitionLoading => loadingNotifier.getLoadingState('face_recognition');

  Timer? _poolingTimerKycProcessStatus;
  final int _poolingIntervalForKycProcessStatus = 10; // #TODO: Get it from a websocket

  @override
  Future<void> reloadData() async {
    await loadContent();
  }

  @override
  Future<void> loadContent() async {
    loadingNotifier.setLoadingState('page_loader', true);

    try {
      final response = await getPixKeyIsAuthorizedUseCase.execute(pixKey: pixKey);

      _pixKeyAuthorizationStatus = response.status;
      
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data['message'] as String? ?? 'Erro ao carregar o status da conta';
      await Sentry.captureException(message, stackTrace: stackTrace);
    } finally {
      loadingNotifier.setLoadingState('page_loader', false);
    }
  }

  @override
  Future<void> doFaceRecognition() async {
    loadingNotifier.setLoadingState('face_recognition', true);

    try {
      final sessionId = const Uuid().v4();

      final user = await getProfileUseCase.execute();

      if (user.cpf.isNull() || user.cpf == null) {
        throw Exception('CPF is null');
      }

      final qitechDeviceScanPlugin = device_scan.QitechDeviceScan();

      await qitechDeviceScanPlugin.startDeviceScan(
        mobileToken: QitechApiKeys.deviceScanKey,
        environment: QiTechEnvironmentKeys.deviceScanEnvironment,
        sessionId: sessionId,
        eventType: 'DEVICE_SCAN_AUTHORIZED_ACCOUNT_REGISTRATION',
        eventId: sessionId,
        documentNumber: user.cpf,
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

      await sendFaceRecognitionKeyAuthorizedAccounts(
        faceRecognitionKey: imageKey,
        sessionId: sessionId,
        targetPixKey: pixKey,
      );
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data['message'] as String? ?? 'Erro ao realizar o reconhecimento facial';
      await Sentry.captureException(message, stackTrace: stackTrace);
    } finally {
      loadingNotifier.setLoadingState('face_recognition', false);
    }
  }

  Future<void> sendFaceRecognitionKeyAuthorizedAccounts({
    required String faceRecognitionKey,
    required String sessionId,
    required String targetPixKey,
  }) async {
    loadingNotifier.setLoadingState('face_recognition', true);

    try {
      final response = await sendFaceRecognitionKeyAuthorizedAccountsUseCase.execute(
        faceRecognitionKey: faceRecognitionKey, 
        sessionId: sessionId, 
        targetPixKey: targetPixKey
      );

       // stop polling
      _poolingTimerKycProcessStatus?.cancel();

      loadingNotifier.setLoadingState('face_recognition', false);

      _pixKeyAuthorizationStatus = PixKeyAuthorizationStatus.pending;

      debugPrint('PixKeyAuthorizationStatus.pending $_pixKeyAuthorizationStatus');

      notifyListeners();

      // await 60 seconds
      await Future.delayed(const Duration(seconds: 60));

      await startPoolingForKycProccessId(kycProcessId: response.id);
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data['message'] as String? ?? 'Erro ao enviar a chave de reconhecimento facial';
      await Sentry.captureException(message, stackTrace: stackTrace);
    } finally {
      loadingNotifier.setLoadingState('face_recognition', false);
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
    );
  }
}
