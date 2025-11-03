import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';


import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart';
import 'package:uuid/uuid.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../api/routes/profile_routes.dart';
import '../../../config/config_provider.dart';
import '../../../core/domain/entities/logger_metadata.dart';
import '../../../shared/services/logger/logger_service.dart';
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

  PixKeyAuthorizationStatus _pixKeyAuthorizationStatus =
      PixKeyAuthorizationStatus.pending;

  @override
  PixKeyAuthorizationStatus get pixKeyAuthorizationStatus =>
      _pixKeyAuthorizationStatus;

  @override
  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  @override
  bool get isFaceRecognitionLoading =>
      loadingNotifier.getLoadingState('face_recognition_loader');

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
      final response =
          await getPixKeyIsAuthorizedUseCase.execute(pixKey: pixKey);

      _pixKeyAuthorizationStatus = response.status;

      // starts polling
      await startPoolingForKycProccessId(kycProcessId: response.id);
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar o status da conta',
        error: e,
        metadata: LoggerMetadata(
          resource: 'PixKeyRegistrationViewModel',
          additionalData: {'action': 'get_pix_key_is_authorized'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao carregar o status da conta',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar o status da conta',
        error: e,
        metadata: LoggerMetadata(
          resource: 'PixKeyRegistrationViewModel',
          additionalData: {'action': 'get_pix_key_is_authorized'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } finally {
      loadingNotifier.setLoadingState('page_loader', false);
    }
  }

  Future<void> startPoolingForKycProccessId(
      {required String kycProcessId}) async {
    _poolingTimerKycProcessStatus = Timer.periodic(
        Duration(seconds: _poolingIntervalForKycProcessStatus), (timer) async {
      final response =
          await getPixKeyIsAuthorizedUseCase.execute(pixKey: pixKey);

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

      final user =
          await GetUserProfileUseCase(routes: ProfileRoutes()).execute();

      if (user.cpf.isNull() || user.cpf == null) {
        throw Exception('CPF is null');
      }

      final qitechKycPlugin = FlutterKycQitech();

      await qitechKycPlugin.startDeviceScan(
        ConfigProvider.instance.apiKeyDeviceScan,
        user.cpf!,
        sessionId,
        sessionId,
        'DEVICE_SCAN_AUTHORIZED_ACCOUNT_REGISTRATION',
        ConfigProvider.instance.qitechEnvironment,
      );

      final rawResponse = await qitechKycPlugin.startFaceRecon(
        ConfigProvider.instance.apiKeyFaceReconAccountAuthorization,
        sessionId,
        '#FFFFFF',
        '#0052CC',
        ConfigProvider.instance.qitechEnvironment,
        FaceReconAudioConfiguration.disable,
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

      final faceRecognitionRequest =
          await SendFaceRecognitionKeyAuthorizedAccountsUseCase(
                  routes: BankingRoutes())
              .execute(
        faceRecognitionKey: imageKey,
        sessionId: sessionId,
        targetPixKey: pixKey,
      );

      _pixKeyAuthorizationStatus =
          faceRecognitionRequest.pixKeyAuthorizationStatus;
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao realizar o reconhecimento facial',
        error: e,
        metadata: LoggerMetadata(
          resource: 'PixKeyRegistrationViewModel',
          additionalData: {'action': 'retry_face_recognition'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao realizar o reconhecimento facial',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao realizar o reconhecimento facial',
        error: e,
        metadata: LoggerMetadata(
          resource: 'PixKeyRegistrationViewModel',
          additionalData: {'action': 'retry_face_recognition'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } finally {
      loadingNotifier.setLoadingState('face_recognition_loader', false);
    }
  }
}
