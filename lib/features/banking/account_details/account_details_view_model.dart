import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../api/routes/profile_routes.dart';
import '../../../core/domain/entities/logger_metadata.dart';
import '../../../shared/components/toast.dart';
import '../../../shared/services/logger/logger_service.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../home/home_factory.dart';
import '../models/bank_info.dart';
import '../use_cases/get_bank_account_use_case.dart';
import '../use_cases/get_pix_key_info_use_case.dart';
import '../use_cases/get_user_profile_use_case.dart';

class AccountDetailsViewModel extends ChangeNotifier {
  AccountDetailsViewModel();

  final LoadingNotifier loadingNotifier = LoadingNotifier();

  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  BankInfo? _bankInfo;

  BankInfo? get bankInfo => _bankInfo;

  String? _bankName;

  String? get bankName => _bankName;

  Future<void> loadContent() async {
    loadingNotifier.setLoadingState('page_loader', true);

    final response = await getBankAccountDetails();

    if (response == null) {
      loadingNotifier.setLoadingState('page_loader', false);
      return;
    }

    _bankInfo = response;

    final documentNumber = await getDocumentNumber();

    if (documentNumber == null) {
      loadingNotifier.setLoadingState('page_loader', false);
      return;
    }

    try {
      final pixKeyInfo = await GetPixKeyInfoUseCase(routes: BankingRoutes())
          .execute(response.accountPixKey, documentNumber);
      _bankName = pixKeyInfo?.financialInstitution;
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar detalhes da conta bancária',
        error: e,
        metadata: LoggerMetadata(
          resource: 'AccountDetailsViewModel',
          additionalData: {
            'action': 'get_bank_account_details',
          },
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao carregar detalhes da conta bancária',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }

    loadingNotifier.setLoadingState('page_loader', false);
  }

  Future<void> copyPixKey(BuildContext context) async {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    await Clipboard.setData(
        ClipboardData(text: _bankInfo?.accountPixKey ?? ''));

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      ToastAlerts.successMessage(message: 'Chave copiada com sucesso!'),
    );
  }

  Future<void> onNextPressed(BuildContext context) async {
    if (!context.mounted) return;

    Navigator.of(context)
        .popUntil((route) => HomeFactory.route == route.settings.name);
  }

  Future<BankInfo?> getBankAccountDetails() async {
    try {
      return await GetBankAccountUseCase(routes: BankingRoutes()).execute();
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar detalhes da conta bancária',
        error: e,
        metadata: LoggerMetadata(
          resource: 'AccountDetailsViewModel',
          additionalData: {
            'action': 'get_bank_account_details',
          },
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao carregar detalhes da conta bancária',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return null;
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar detalhes da conta bancária',
        error: e,
        metadata: LoggerMetadata(
          resource: 'AccountDetailsViewModel',
          additionalData: {
            'action': 'get_bank_account_details',
          },
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }

  Future<String?> getDocumentNumber() async {
    try {
      final userInfo =
          await GetUserProfileUseCase(routes: ProfileRoutes()).execute();
      return userInfo.enterprises?.first.documentNumber;
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao obter número do documento',
        error: e,
        metadata: LoggerMetadata(
          resource: 'AccountDetailsViewModel',
          additionalData: {
            'action': 'get_document_number',
          },
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao obter número do documento',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return null;
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao obter número do documento',
        error: e,
        metadata: LoggerMetadata(
          resource: 'AccountDetailsViewModel',
          additionalData: {
            'action': 'get_document_number',
          },
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return null;
    }
  }
}
