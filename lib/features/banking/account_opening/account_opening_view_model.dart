import 'dart:async';
// import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart' as kyc;
// import 'package:qitech_device_scan/qitech_device_scan.dart' as device_scan;
import 'package:sentry_flutter/sentry_flutter.dart';
// import 'package:uuid/uuid.dart';

// import '../../../qitech_keys.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/extensions/general_extensions.dart';
import '../use_cases/get_bank_account_status_use_case.dart';
import '../use_cases/get_user_profile_use_case.dart';
import '../use_cases/send_face_recognition_key_use_case.dart';
import 'account_opening_view_controller.dart';

class AccountOpeningViewModel extends AccountOpeningProtocol {
  final GetBankAccountStatusUseCase getBankAccountStatusUseCase;
  final SendFaceRecognitionKeysUseCase sendFaceRecognitionKeysUseCase;
  final GetUserProfileUseCase getProfileUseCase;

  AccountOpeningViewModel({
    required this.getBankAccountStatusUseCase,
    required this.sendFaceRecognitionKeysUseCase,
    required this.getProfileUseCase,
  });
  
  @override
  final LoadingNotifier loadingNotifier = LoadingNotifier();

  @override
  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  @override
  bool get isFaceRecognitionLoading => loadingNotifier.getLoadingState('face_recognition_loader');

  @override
  bool get isTermsOfServiceLoading => loadingNotifier.getLoadingState('terms_of_service_loader');

  BankAccountStatusEnum _accountStatus = BankAccountStatusEnum.notFound;

  @override
  BankAccountStatusEnum get accountStatus => _accountStatus;

  Timer? _pollingTimer;
  final int _pollingIntervalSecondsForAccountStatus = 5; // #TODO: Get it from a websocket

  @override
  Future<void> reloadData() async {
    await loadContent();
  }

  @override
  Future<void> loadContent() async {
    loadingNotifier.setLoadingState('page_loader', true);

    try {
      await getAccountOpeningStatus();

      await startPollingForAccountStatus();
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data['message'] as String? ?? 'Erro ao carregar o status da conta';
      await Sentry.captureException(message, stackTrace: stackTrace);
    } finally {
      loadingNotifier.setLoadingState('page_loader', false);
    }
  }

  Future<void> startPollingForAccountStatus() async {
    _pollingTimer?.cancel();

    _pollingTimer = Timer.periodic(Duration(seconds: _pollingIntervalSecondsForAccountStatus), (timer) async {
      await getAccountOpeningStatus();

      notifyListeners();

      if (_accountStatus == BankAccountStatusEnum.active) {
        timer.cancel();
      }
    });
  }

  Future<void> getAccountOpeningStatus() async {
    final result = await getBankAccountStatusUseCase.execute();
    _accountStatus = result.status;
    debugPrint('Account status: $_accountStatus');
  }

  @override
  Future<void> doFaceRecognition() async {
    loadingNotifier.setLoadingState('face_recognition_loader', true);

    try {
      // final sessionId = const Uuid().v4();

      final user = await getProfileUseCase.execute();

      if (user.cpf.isNull() || user.cpf == null) {
        throw Exception('CPF is null');
      }

      // final qitechDeviceScanPlugin = device_scan.QitechDeviceScan();

      // await qitechDeviceScanPlugin.startDeviceScan(
      //   mobileToken: QitechApiKeys.deviceScanKey,
      //   environment: QiTechEnvironmentKeys.deviceScanEnvironment,
      //   sessionId: sessionId,
      //   eventType: 'DEVICE_SCAN',
      //   eventId: sessionId,
      //   documentNumber: user.cpf,
      // );

      // final kycPlugin = kyc.FlutterKycQitech();

      // final rawResponse = await kycPlugin.startFaceRecon(
      //   QitechApiKeys.faceReconKey,
      //   sessionId,
      //   '#FFFFFF',
      //   '#0052CC',
      //   QiTechEnvironmentKeys.faceReconEnvironment,
      //   kyc.FaceReconAudioConfiguration.disable,
      //   true,
      //   true,
      //   true,
      //   false,
      //   user.cpf!,
      // );

      // if (rawResponse == null) {
      //   throw Exception('Face recon response is null');
      // }

      // final response = json.decode(rawResponse) as Map<String, dynamic>;

      // final imageKey = response['image_key'] as String;

      // await sendFaceRecognitionKeysUseCase.execute(
      //   faceRecognitionKey: imageKey,
      //   sessionId: sessionId,
      // );

      // stop polling
      _pollingTimer?.cancel();

      // stop loading
      loadingNotifier.setLoadingState('face_recognition_loader', false);

      // set status to pending
      _accountStatus = BankAccountStatusEnum.pending;

      notifyListeners();

      // await 60 seconds
      await Future.delayed(const Duration(seconds: 60));

      // start polling again
      await startPollingForAccountStatus();
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data['message'] as String? ?? 'Erro ao realizar o reconhecimento facial';
      await Sentry.captureException(message, stackTrace: stackTrace);
    } finally {
      loadingNotifier.setLoadingState('face_recognition_loader', false);
    }
  }

  @override
  void doActiveAccount(){
    onActiveAccount?.call();       
  }

  @override
  void doSignContract() {
    onSignContract?.call();
  }

  @override
  void cancelPolling() {
    _pollingTimer?.cancel();
  }
}
