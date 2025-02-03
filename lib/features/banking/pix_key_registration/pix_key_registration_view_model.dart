import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart' as kyc;
import 'package:qitech_device_scan/qitech_device_scan.dart' as device_scan;
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:uuid/uuid.dart';

import '../../../qitech_keys.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/extensions/general_extensions.dart';
import '../use_cases/get_user_profile_use_case.dart';
import 'pix_key_registration_view_controller.dart';

class PixKeyRegistrationViewModel extends PixKeyRegistrationProtocol {
  @override
  final String pixKey;
  
  final GetUserProfileUseCase getProfileUseCase;

  PixKeyRegistrationViewModel({ 
    required this.pixKey,
    required this.getProfileUseCase,
  });
  
  @override
  final LoadingNotifier loadingNotifier = LoadingNotifier();

  @override
  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  @override
  bool get isFaceRecognitionLoading => loadingNotifier.getLoadingState('face_recognition');

  @override
  Future<void> reloadData() async {
    await loadContent();
  }

  @override
  Future<void> loadContent() async {
    loadingNotifier.setLoadingState('page_loader', true);

    try {
      await Future.delayed(const Duration(seconds: 4));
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

      debugPrint('Image key: $imageKey');

      // register the account with the image key
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data['message'] as String? ?? 'Erro ao realizar o reconhecimento facial';
      await Sentry.captureException(message, stackTrace: stackTrace);
    } finally {
      loadingNotifier.setLoadingState('face_recognition', false);
    }
  }
}
