import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../../../api/routes/banking_routes.dart';
import '../../../api/routes/profile_routes.dart';
import '../../../core/domain/entities/logger_metadata.dart';
import '../../../shared/services/logger/logger_service.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../home/home_factory.dart';
import '../banking_factory.dart';
import '../models/pix_claim_status.dart';
import '../use_cases/get_pix_claim_status_use_case.dart';
import '../use_cases/get_user_profile_use_case.dart';

class PixClaimViewModel extends ChangeNotifier {
  PixClaimViewModel();

  final LoadingNotifier loadingNotifier = LoadingNotifier();

  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  bool get isClaimPixLoading =>
      loadingNotifier.getLoadingState('claim_pix_loader');

  PixClaimStatusEnum _pixClaimStatus = PixClaimStatusEnum.not_initialized;

  PixClaimStatusEnum get pixClaimStatus => _pixClaimStatus;

  Future<void> loadContent() async {
    loadingNotifier.setLoadingState('page_loader', true);

    await Future.delayed(const Duration(seconds: 2));

    final status = await getPixClaimStatus();
    _pixClaimStatus = status;

    loadingNotifier.setLoadingState('page_loader', false);
  }

  Future<PixClaimStatusEnum> getPixClaimStatus() async {
    try {
      final bankAccountRoutes = BankingRoutes();
      return await GetPixClaimStatusUseCaseUseCase(routes: bankAccountRoutes)
          .execute();
    } on DioException catch (e, stackTrace) {
      debugPrintStack(stackTrace: stackTrace);
      if (e.response?.statusCode == 404) {
        return PixClaimStatusEnum.not_initialized;
      }

      LoggerService.error(
        'Erro ao buscar o status do pix claim',
        error: e,
        metadata: LoggerMetadata(
          resource: 'PixClaimViewModel',
          additionalData: {'action': 'get_pix_claim_status'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao buscar o status do pix claim',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      return PixClaimStatusEnum.failed;
    }
  }

  Future<String?> getDocumentNumber() async {
    try {
      final userInfo =
          await GetUserProfileUseCase(routes: ProfileRoutes()).execute();
      return userInfo.enterprises?.first.documentNumber;
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar o número do documento',
        error: e,
        metadata: LoggerMetadata(
          resource: 'PixClaimViewModel',
          additionalData: {'action': 'get_document_number'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao buscar o número do documento',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return null;
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar o número do documento',
        error: e,
        metadata: LoggerMetadata(
          resource: 'PixClaimViewModel',
          additionalData: {'action': 'get_document_number'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return null;
    }
  }

  Future<void> startPixClaim(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 2));

    _pixClaimStatus = PixClaimStatusEnum.pending_confirmation;

    loadingNotifier.setLoadingState('claim_pix_loader', false);

    await Future.delayed(const Duration(seconds: 5));

    if (!context.mounted) return;

    await Navigator.of(context).pushNamedAndRemoveUntil(
      BankingFactory.accountDetailsRoute,
      (route) => HomeFactory.route == route.settings.name,
    );
  }
}
