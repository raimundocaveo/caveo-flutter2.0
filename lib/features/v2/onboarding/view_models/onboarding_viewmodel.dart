import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../models/user_session.dart';
import '../../../../shared/services/event_analytics/mixpanel_event_analytics.dart';
import '../../../../support/utils/event_trigger.dart';
import '../../../../support/utils/session_manager.dart';
import '../../../auth/services/auth_storage.dart';
import '../../../home/home_factory.dart';
import '../../../menu/registration_steps/registration_steps_view_controller.dart';
import '../../../scheduling/di/scheduling_factory.dart';
import '../../../terms/data/enums/terms_kind_enum.dart';
import '../../../terms/repositories/terms_repository.dart';
import '../data/models/onboarding_enums.dart';
import '../data/models/onboarding_model.dart';
import '../data/repositories/onboarding_repository.dart';

class OnboardingViewModel extends ChangeNotifier {
  final OnboardingRepository onboardingRepository;
  final AuthStorage authStorage;
  final SessionManagerProtocol _sessionManager = SessionManager.instance;
  final TermsRepository termsRepository;

  OnboardingModel onboardingModel;

  late final loadCommand = Command0(_handleLoad);
  late final sendDocumentsCommand = Command0(_handleSendDocuments);
  late final getUserDataCommand = Command0(_handleUserSession);
  late final logoutCommand = Command0(logout);

  OnboardingViewModel({
    required this.onboardingRepository,
    required this.onboardingModel,
    required this.authStorage,
    required this.termsRepository,
  });

  AsyncResult<Unit> logout() async {
    try {
      await authStorage.deleteUser();

      return const Success(unit);
    } on Exception {
      return Failure(Exception('Logout failed'));
    }
  }

  UserSession? get user => _sessionManager.user;

  AsyncResult<Unit> _handleLoad() async {
    try {
      final response = await onboardingRepository.getCurrentOpeningStep();

      final bankingTerms = await termsRepository.getLatestTermByKind(
        TermsKindEnum.bankingTerms,
      );

      final bankingTerm = bankingTerms.getOrNull();

      final currentStep = response.getOrThrow().step;

      final currentAnswer = response.getOrThrow().currentQuestion;

      onboardingModel = onboardingModel.copyWith(
        currentStep: currentStep,
        currentAnswer: currentAnswer,
        bankingTerm: bankingTerm,
      );

      notifyListeners();

      return const Success(unit);
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  final stepToScreenMap = {
    OpeningStep.userDocumentsCollecting: '/onboarding/personal_document',
    OpeningStep.companyDocumentsCollecting:
        '/onboarding/legal_person/legal_resume',
    OpeningStep.userFaceRecognition:
        '/onboarding/personal_document/face_recognition',
    OpeningStep.digitalCertificateNaturalPerson:
        SchedulingFactory.schedulingHomeRoute,
    OpeningStep.digitalCertificateNaturalPersonIssued:
        RegistrationStepsViewController.route,
    OpeningStep.onboardingFinished: HomeFactory.route
  };

  final answerToScreenMap = {
    OpeningQuestion.personalIdentification: '/onboarding/personal_document',
    OpeningQuestion.faceRecognition:
        '/onboarding/personal_document/face_recognition',
    OpeningQuestion.personalInformation:
        '/onboarding/legal_person/legal_resume',
    OpeningQuestion.enterpriseInformation:
        '/onboarding/personal_document/face_recognition',
    OpeningQuestion.onboardingFinished:
        '/onboarding/personal_document/face_recognition',
  };

  AsyncResult<String> _handleSendDocuments() async {
    unawaited(MixPanelEventAnalytics()
        .trackEvent(Event.clicou_enviar_documentacao.name));
    try {
      final screen = answerToScreenMap[onboardingModel.currentAnswer];

      if (screen == null) {
        return Failure(Exception('Invalid onboarding step'));
      }

      final bankingTerm = onboardingModel.bankingTerm;

      if (bankingTerm != null) {
        await termsRepository.acceptTerms([bankingTerm.id]);
      }

      return Success(screen);
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  AsyncResult<UserSession> _handleUserSession() async {
    try {
      final user = _sessionManager.user;

      if (user == null) {
        return Failure(Exception('User not found'));
      }

      return Success(user);
    } on Exception {
      return Failure(Exception('User not found'));
    }
  }
}
