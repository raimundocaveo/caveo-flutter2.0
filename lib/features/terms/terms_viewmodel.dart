import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../api/routes/banking_routes.dart';
import '../../api/routes/profile_routes.dart';
import '../../shared/services/event_analytics/mixpanel_event_analytics.dart';
import '../../support/utils/event_trigger.dart';
import '../banking/use_cases/get_bank_account_status_use_case.dart';
import '../banking/use_cases/get_user_profile_use_case.dart';
import 'data/models/get_terms_response.dart';
import 'repositories/terms_repository.dart';

class TermsViewModel extends ChangeNotifier {
  final TermsRepository termsRepository;

  late final loadCommand = Command0(_handleLoad);

  late final acceptTermsCommand = Command1(_handleAcceptTerms);

  TermsViewModel({
    required this.termsRepository,
  });

  List<Term> terms = [];

  bool hasFinishedOnboarding = false;
  bool hasPendingBankingOnboarding = false;

  AsyncResult<Unit> _handleLoad() async {
    try {
      final response = await termsRepository.getTerms();

      if (response.isError()) {
        return Failure(Exception('Erro ao buscar termos'));
      }

      final data = response.getOrThrow();

      terms = data.terms;

      final userInfo = await _handleLoadUserInfo();

      if (userInfo.isError()) {
        return Failure(Exception('Erro ao buscar informações do usuário'));
      }

      final userInfoData = userInfo.getOrThrow();

      hasFinishedOnboarding = userInfoData['hasFinishedOnboarding'] ?? false;

      hasPendingBankingOnboarding =
          userInfoData['hasPendingBankingOnboarding'] ?? false;

      return const Success(unit);
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  AsyncResult<Unit> _handleAcceptTerms(List<int> termIds) async {

    unawaited(MixPanelEventAnalytics().trackEvent(Event.clicou_confirmar_condicao_ev.name));
    final response = await termsRepository.acceptTerms(termIds);

    if (response.isError()) {
      return Failure<Unit, Exception>(Exception('Erro ao aceitar termos'));
    }

    return const Success(unit);
  }

  AsyncResult<Map<String, bool>> _handleLoadUserInfo() async {
    final bankAccountStatus = await GetBankAccountStatusUseCase(
      routes: BankingRoutes(),
    ).getBankAccountStatus();

    final profile =
        await GetUserProfileUseCase(routes: ProfileRoutes()).execute();

    final hasFinishedOnboarding = profile.documentsCollected ?? false;

    final hasPendingBankingOnboarding =
        bankAccountStatus == BankAccountStatusEnum.pendingContractSign ||
            bankAccountStatus == BankAccountStatusEnum.pendingFaceRecognition;

    final userInfo = {
      'hasFinishedOnboarding': hasFinishedOnboarding,
      'hasPendingBankingOnboarding': hasPendingBankingOnboarding,
    };

    return Success(userInfo);
  }
}
