import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart';
import 'package:provider/provider.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:uuid/uuid.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../api/routes/profile_routes.dart';
import '../../../core/domain/entities/logger_metadata.dart';
import '../../../qitech_keys.dart';
import '../../../shared/services/auth_service.dart';
import '../../../shared/services/logger/logger_service.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/extensions/general_extensions.dart';
import '../../../support/utils/app_routes.dart';
import '../../home/home_factory.dart';
import '../banking_factory.dart';
import '../use_cases/get_bank_account_status_use_case.dart';
import '../use_cases/get_unsigned_terms_use_case.dart';
import '../use_cases/get_user_profile_use_case.dart';
import '../use_cases/send_face_recognition_key_use_case.dart';

class OnboardingBankingViewModel extends ChangeNotifier {
  OnboardingBankingViewModel();

  final LoadingNotifier loadingNotifier = LoadingNotifier();

  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  bool get isAccountOpeningLoading =>
      loadingNotifier.getLoadingState('account_opening_loader');

  BankAccountStatusEnum _bankingAccountStatus = BankAccountStatusEnum.notFound;

  BankAccountStatusEnum get bankingAccountStatus => _bankingAccountStatus;

  Future<BankAccountStatusEnum> getBankAccountStatus() async {
    final getBankAccountStatusUseCase =
        GetBankAccountStatusUseCase(routes: BankingRoutes());

    try {
      final bankAccountStatus =
          await getBankAccountStatusUseCase.getBankAccountStatus();

      final isBankingAccountPendingBackoffice = getBankAccountStatusUseCase
          .isBankingAccountPendingBackOffice(bankAccountStatus);

      final isBankingAccountNotAvailable = getBankAccountStatusUseCase
          .isBankingAccountNotAvailable(bankAccountStatus);

      if (isBankingAccountPendingBackoffice || isBankingAccountNotAvailable) {
        return BankAccountStatusEnum.notFound;
      }

      return bankAccountStatus;
    } on DioException catch (e, stackTrace) {
      if (e.response?.statusCode == 404) {
        return BankAccountStatusEnum.notFound;
      }

      LoggerService.error(
        'Erro ao carregar o status da conta bancária',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingBankingViewModel',
          additionalData: {
            'action': 'get_bank_account_status',
          },
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao carregar o status da conta bancária',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      return BankAccountStatusEnum.error;
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar o status da conta bancária',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingBankingViewModel',
          additionalData: {
            'action': 'get_bank_account_status',
          },
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      return BankAccountStatusEnum.error;
    } finally {
      notifyListeners();
    }
  }

  Future<void> loadContent() async {
    loadingNotifier.setLoadingState('page_loader', true);

    final accountStatus = await getBankAccountStatus();

    _bankingAccountStatus = accountStatus;

    loadingNotifier.setLoadingState('page_loader', false);
  }

  Future<void> startAccountOpening(BuildContext context) async {
    switch (_bankingAccountStatus) {
      case BankAccountStatusEnum.pendingContractSign:
        loadingNotifier.setLoadingState('account_opening_loader', true);
        if (!context.mounted) return;
        await showTermsOfServiceModal(
            context, () => confirmContractSign(context));
        break;
      case BankAccountStatusEnum.pendingFaceRecognition:
        loadingNotifier.setLoadingState('account_opening_loader', true);
        if (!context.mounted) return;
        await showFaceRecognition(context, confirmFaceRecognition);
        break;
      default:
        break;
    }
  }

  Future<void> showTermsOfServiceModal(
      BuildContext context, AsyncCallback onComplete) async {
    final termsResponse =
        await GetUnsignedTermsUseCase(routes: BankingRoutes()).execute();

    if (!context.mounted) return;

    if (termsResponse.isEmpty) {
      await confirmContractSign(context);
      return;
    }

    await Navigator.of(context)
        .pushNamedAndRemoveUntil(AppRoutes.terms, (route) => false);
  }

  Future<void> confirmContractSign(BuildContext context) async {
    loadingNotifier.setLoadingState('account_opening_loader', true);

    try {
      final authService = Provider.of<AuthService>(context, listen: false);

      await authService.saveAcceptedTermsOfServiceBanking();

      _bankingAccountStatus = BankAccountStatusEnum.pendingFaceRecognition;

      if (!context.mounted) return;

      await showFaceRecognition(context, confirmFaceRecognition);
    } on DioException catch (e) {
      final message = e.response?.data?['message'] ?? e.message;

      LoggerService.error(
        'Erro ao confirmar o contrato de serviço',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingBankingViewModel',
          additionalData: {
            'action': 'confirm_contract_sign',
          },
          response: {
            'error_message':
                message ?? 'Erro ao confirmar o contrato de serviço: $e',
            'status_code': e.response?.statusCode,
            'stack_trace': e.stackTrace.toString(),
          },
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao confirmar o contrato de serviço',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingBankingViewModel',
          additionalData: {
            'action': 'confirm_contract_sign',
          },
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }

  Future<void> confirmFaceRecognition() async {
    loadingNotifier.setLoadingState('account_opening_loader', true);
    _bankingAccountStatus = BankAccountStatusEnum.pending;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 120));

    final accountStatus = await getBankAccountStatus();
    _bankingAccountStatus = accountStatus;
    notifyListeners();
  }

  Future<void> showFaceRecognition(
      BuildContext context, AsyncCallback onComplete) async {
    try {
      final sessionId = const Uuid().v4();

      final user =
          await GetUserProfileUseCase(routes: ProfileRoutes()).execute();

      if (user.cpf.isNull() || user.cpf == null) {
        throw Exception('CPF is null');
      }

      final qitechKycPlugin = FlutterKycQitech();

      await qitechKycPlugin.startDeviceScan(
        QitechApiKeys.deviceScanKey,
        user.cpf!,
        sessionId,
        sessionId,
        'DEVICE_SCAN',
        QiTechEnvironmentKeys.qitechEnvironment,
      );

      final rawResponse = await qitechKycPlugin.startFaceRecon(
        QitechApiKeys.faceReconKey,
        sessionId,
        '#FFFFFF',
        '#0052CC',
        QiTechEnvironmentKeys.qitechEnvironment,
        FaceReconAudioConfiguration.disable,
        true,
        true,
        true,
        false,
        user.cpf!,
      );

      if (rawResponse.isNull()) {
        throw Exception('Face recon response is null');
      }

      final response = json.decode(rawResponse!) as Map<String, dynamic>;

      if (response.containsKey('error')) {
        return;
      }

      final imageKey = response['image_key'] as String;

      await SendFaceRecognitionKeysUseCase(routes: BankingRoutes()).execute(
        faceRecognitionKey: imageKey,
        sessionId: sessionId,
      );

      await onComplete.call();
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data?['message'] ?? e.message;

      LoggerService.error(
        'Erro ao realizar o reconhecimento facial',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingBankingViewModel',
          additionalData: {
            'action': 'show_face_recognition',
          },
          response: {
            'error_message':
                message ?? 'Erro ao realizar o reconhecimento facial: $e',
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
          resource: 'OnboardingBankingViewModel',
          additionalData: {
            'action': 'show_face_recognition',
          },
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } finally {
      loadingNotifier.setLoadingState('account_opening_loader', false);
    }
  }

  Future<void> onActiveAccountPressed(BuildContext context) async {
    await Navigator.of(context).pushNamedAndRemoveUntil(
      BankingFactory.accountDetailsRoute,
      (route) => HomeFactory.route == route.settings.name,
    );
  }
}
