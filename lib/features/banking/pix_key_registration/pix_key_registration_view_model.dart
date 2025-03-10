import 'dart:async';

import 'package:dio/dio.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import '../../../shared/utils/loading_notifier.dart';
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
  final SendFaceRecognitionKeyAuthorizedAccountsUseCase sendFaceRecognitionKeyAuthorizedAccountsUseCase;
  final GetPixKeyIsAuthorizedUseCase getPixKeyIsAuthorizedUseCase;

  PixKeyRegistrationViewModel({ 
    required this.pixKey,
    required this.documentNumber,
    required this.getProfileUseCase,
    required this.sendFaceRecognitionKeyAuthorizedAccountsUseCase,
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
      await Sentry.captureException(message, stackTrace: stackTrace);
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
}
