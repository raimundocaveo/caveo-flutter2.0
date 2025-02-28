import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart' as kyc;
import 'package:provider/provider.dart';
import 'package:qitech_device_scan/qitech_device_scan.dart' as device_scan;
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:uuid/uuid.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../api/routes/profile_routes.dart';
import '../../../qitech_keys.dart';
import '../../../shared/services/auth_service.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/components/privacy_policy.dart';
import '../../../support/extensions/general_extensions.dart';
import '../../../support/utils/localize.dart';
import '../../home/home_factory.dart';
import '../banking_factory.dart';
import '../use_cases/get_bank_account_status_use_case.dart';
import '../use_cases/get_bank_account_use_case.dart';
import '../use_cases/get_user_profile_use_case.dart';
import '../use_cases/send_face_recognition_key_use_case.dart';

class OnboardingBankingViewModel extends ChangeNotifier {
  OnboardingBankingViewModel();

  final LoadingNotifier loadingNotifier = LoadingNotifier();

  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  bool get isAccountOpeningLoading => loadingNotifier.getLoadingState('account_opening_loader');

  BankAccountStatusEnum _bankingAccountStatus = BankAccountStatusEnum.notFound;

  BankAccountStatusEnum get bankingAccountStatus => _bankingAccountStatus;

  Future<BankAccountStatusEnum> getBankAccountStatus() async {
    try {
      final bankAccountRoutes = BankingRoutes();
      final response = await GetBankAccountStatusUseCase(routes: bankAccountRoutes).execute();
      return response.status;
    } on Exception catch (e, stackTrace) {
      if (e is DioException && e.response?.statusCode == 404) {
        return BankAccountStatusEnum.notFound;
      }

      await Sentry.captureException(e, stackTrace: stackTrace);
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
        if(!context.mounted) return;
        await showTermsOfServiceModal(context, () => confirmContractSign(context));
        break;
      case BankAccountStatusEnum.pendingFaceRecognition:
        loadingNotifier.setLoadingState('account_opening_loader', true);
        if(!context.mounted) return;
        await showFaceRecognition(context, confirmFaceRecognition);
        break;
      default:
        break;
    } 
  }
  

  Future<void> showTermsOfServiceModal(BuildContext context, AsyncCallback onComplete) async {
    return await showModalBottomSheet(
      context: context,
      enableDrag: false,
      isDismissible: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      builder: (ctx) => PopScope(
        onPopInvoked: (didPop) {},
        child: PrivacyPolicy(
          icon: Icons.verified_user,
          title: Localize.instance.l10n.termsOfUsePrivacyPolicyTitle,
          onComplete: onComplete,
        ),
      ),
    );
  }

  Future<void> confirmContractSign(BuildContext context) async {
    try {
      final authService = Provider.of<AuthService>(context, listen: false);

      await authService.saveAcceptedTermsOfServiceBanking();
      
      if(!context.mounted) return;

      await showFaceRecognition(context, confirmFaceRecognition);
    } on DioException catch (e) {
      final message = e.response?.data['message'];

      await Sentry.captureException(
        message,
        stackTrace: e.stackTrace,
      );
    }
  }

  Future<void> confirmFaceRecognition() async {
    _bankingAccountStatus = BankAccountStatusEnum.pending;
    notifyListeners();
    
    await Future.delayed(const Duration(seconds: 60));

    final accountStatus = await getBankAccountStatus();
    _bankingAccountStatus = accountStatus;
    notifyListeners();
  }

  Future<void> showFaceRecognition(BuildContext context, AsyncCallback onComplete) async {
    try {   
      final sessionId = const Uuid().v4();

      final user = await GetUserProfileUseCase(routes: ProfileRoutes()).execute();

      if (user.cpf.isNull() || user.cpf == null) {
        throw Exception('CPF is null');
      }

      final qitechDeviceScanPlugin = device_scan.QitechDeviceScan();

      await qitechDeviceScanPlugin.startDeviceScan(
        mobileToken: QitechApiKeys.deviceScanKey,
        environment: QiTechEnvironmentKeys.deviceScanEnvironment,
        sessionId: sessionId,
        eventType: 'DEVICE_SCAN',
        eventId: sessionId,
        documentNumber: user.cpf,
      );

      final kycPlugin = kyc.FlutterKycQitech();

      final rawResponse = await kycPlugin.startFaceRecon(
        QitechApiKeys.faceReconKey,
        sessionId,
        '#FFFFFF',
        '#0052CC',
        QiTechEnvironmentKeys.faceReconEnvironment,
        kyc.FaceReconAudioConfiguration.disable,
        true,
        true,
        true,
        false,
        user.cpf!,
      );

      if (rawResponse == null) {
        throw Exception('Face recon response is null');
      }

      final response = json.decode(rawResponse) as Map<String, dynamic>;

      final imageKey = response['image_key'] as String;

      await SendFaceRecognitionKeysUseCase(routes: BankingRoutes()).execute(
        faceRecognitionKey: imageKey,
        sessionId: sessionId,
      );

      await onComplete.call();
    } on DioException catch (e) {
      final message = e.response?.data?['message'] ?? e.message;

      await Sentry.captureException(
        message,
        stackTrace: e.stackTrace,
      );
    } finally {
      loadingNotifier.setLoadingState('account_opening_loader', false);
    }
  }

  Future<void> onActiveAccountPressed(BuildContext context) async {
    final bankAccount = await GetBankAccountUseCase(routes: BankingRoutes()).execute();

    if (bankAccount == null) {
      return;
    }

    final uuidRegex = RegExp(
      r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-5][0-9a-f]{3}-[089ab][0-9a-f]{3}-[0-9a-f]{12}$', 
      caseSensitive: false
    );

    final isRandomKey = uuidRegex.hasMatch(bankAccount.accountPixKey);

    if(!context.mounted) return;

    // TODO - Implement the following code when claim pix is done
    // if(isRandomKey) {
    //   await Navigator.of(context).pushNamedAndRemoveUntil(
    //     BankingFactory.pixClaimRoute,
    //     (route) => HomeFactory.route == route.settings.name, 
    //   );
    // } else {
    //   await Navigator.of(context).pushNamedAndRemoveUntil(
    //     BankingFactory.accountDetailsRoute,
    //     (route) => HomeFactory.route == route.settings.name, 
    //   );
    // }

    await Navigator.of(context).pushNamedAndRemoveUntil(
      BankingFactory.accountDetailsRoute,
      (route) => HomeFactory.route == route.settings.name, 
    );
  }
}
