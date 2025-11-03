import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../models/user_session.dart';
import '../../../../shared/services/logger/logger.dart';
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
    LoggerService.info(
      'Iniciando logout do onboarding',
      metadata: LoggerMetadata(
        resource: 'OnboardingViewModelV2',
        userId: _sessionManager.user?.userId,
        additionalData: {'action': 'logout'},
      ),
    );

    try {
      // Ensure SessionManager is cleaned up
      await _sessionManager.deleteSessionWithoutRedirect();
      
      // Delete user from AuthStorage
      await authStorage.deleteUser();
      
      // Clear tokens explicitly
      await authStorage.saveToken(token: null, refreshToken: null);

      LoggerService.info(
        'Logout do onboarding realizado com sucesso',
        metadata: LoggerMetadata(
          resource: 'OnboardingViewModelV2',
          userId: _sessionManager.user?.userId,
          additionalData: {'action': 'logout'},
        ),
      );

      return const Success(unit);
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao realizar logout do onboarding',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingViewModelV2',
          userId: _sessionManager.user?.userId,
          additionalData: {'action': 'logout'},
          response: {'error': e.toString()},
        ),
      );

      // Force clear even on error
      await _sessionManager.deleteSessionWithoutRedirect();
      
      return Failure(Exception('Logout failed'));
    }
  }

  UserSession? get user => _sessionManager.user;

  AsyncResult<Unit> _handleLoad() async {
    LoggerService.debug(
      'Iniciando carregamento dos dados do onboarding',
      metadata: LoggerMetadata(
        resource: 'OnboardingViewModelV2',
        userId: _sessionManager.user?.userId,
        additionalData: {'action': 'load_onboarding_data'},
      ),
    );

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

      LoggerService.info(
        'Dados do onboarding carregados com sucesso',
        metadata: LoggerMetadata(
          resource: 'OnboardingViewModelV2',
          userId: _sessionManager.user?.userId,
          additionalData: {'action': 'load_onboarding_data'},
          response: {
            'current_step': currentStep.toString(),
            'current_answer': currentAnswer.toString(),
            'has_banking_term': bankingTerm != null,
            'banking_term_id': bankingTerm?.id,
          },
        ),
      );

      notifyListeners();

      return const Success(unit);
    } on DioException catch (e) {
      LoggerService.error(
        'Erro de rede ao carregar dados do onboarding',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingViewModelV2',
          userId: _sessionManager.user?.userId,
          additionalData: {'action': 'load_onboarding_data'},
          response: {
            'status_code': e.response?.statusCode,
            'error': e.toString(),
          },
        ),
      );

      return Failure(e);
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao carregar dados do onboarding',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingViewModelV2',
          userId: _sessionManager.user?.userId,
          additionalData: {'action': 'load_onboarding_data'},
          response: {'error': e.toString()},
        ),
      );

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
    OpeningQuestion.personalInformation: '/onboarding/personal_document/resume',
    OpeningQuestion.enterpriseInformation:
        '/onboarding/legal_person/legal_resume',
    OpeningQuestion.onboardingFinished: '/home',
  };

  AsyncResult<String> _handleSendDocuments() async {
    LoggerService.info(
      'Iniciando envio de documentação do onboarding',
      metadata: LoggerMetadata(
        resource: 'OnboardingViewModelV2',
        userId: _sessionManager.user?.userId,
        additionalData: {'action': 'send_documents'},
        response: {
          'current_step': onboardingModel.currentStep.toString(),
          'current_answer': onboardingModel.currentAnswer.toString(),
          'has_banking_term': onboardingModel.bankingTerm != null,
        },
      ),
    );

    try {
      final screen = answerToScreenMap[onboardingModel.currentAnswer];

      if (screen == null) {
        LoggerService.error(
          'Etapa de onboarding inválida',
          metadata: LoggerMetadata(
            resource: 'OnboardingViewModelV2',
            userId: _sessionManager.user?.userId,
            additionalData: {'action': 'send_documents'},
            response: {
              'current_answer': onboardingModel.currentAnswer.toString(),
            },
          ),
        );

        return Failure(Exception('Invalid onboarding step'));
      }

      final bankingTerm = onboardingModel.bankingTerm;

      if (bankingTerm != null) {
        LoggerService.info(
          'Aceitando termos de abertura',
          metadata: LoggerMetadata(
            resource: 'OnboardingViewModelV2',
            userId: _sessionManager.user?.userId,
            additionalData: {'action': 'accept_terms'},
            response: {'terms_id': bankingTerm.id},
          ),
        );

        await termsRepository.acceptTerms([bankingTerm.id]);
      }

      LoggerService.info(
        'Documentação do onboarding enviada com sucesso',
        metadata: LoggerMetadata(
          resource: 'OnboardingViewModelV2',
          userId: _sessionManager.user?.userId,
          additionalData: {'action': 'send_documents'},
          response: {
            'next_screen': screen,
            'current_step': onboardingModel.currentStep.toString(),
            'current_answer': onboardingModel.currentAnswer.toString(),
          },
        ),
      );

      return Success(screen);
    } on DioException catch (e) {
      LoggerService.error(
        'Erro de rede ao enviar documentação do onboarding',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingViewModelV2',
          userId: _sessionManager.user?.userId,
          additionalData: {'action': 'send_documents'},
          response: {
            'error': e.toString(),
            'status_code': e.response?.statusCode,
          },
        ),
      );

      return Failure(e);
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao enviar documentação do onboarding',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingViewModelV2',
          userId: _sessionManager.user?.userId,
          additionalData: {'action': 'send_documents'},
          response: {'error': e.toString()},
        ),
      );

      return Failure(e);
    }
  }

  AsyncResult<UserSession> _handleUserSession() async {
    LoggerService.debug(
      'Verificando sessão do usuário no onboarding',
      metadata: const LoggerMetadata(
        resource: 'OnboardingViewModelV2',
        additionalData: {'action': 'get_user_session'},
      ),
    );

    try {
      final user = _sessionManager.user;

      if (user == null) {
        LoggerService.warn(
          'Usuário não encontrado na sessão do onboarding',
          metadata: const LoggerMetadata(
            resource: 'OnboardingViewModelV2',
            additionalData: {'action': 'get_user_session'},
          ),
        );

        return Failure(Exception('User not found'));
      }

      LoggerService.info(
        'Sessão do usuário verificada com sucesso no onboarding',
        metadata: LoggerMetadata(
          resource: 'OnboardingViewModelV2',
          userId: user.userId,
          additionalData: {'action': 'get_user_session'},
          response: {
            'user_name': user.name,
            'user_email': user.email,
          },
        ),
      );

      return Success(user);
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao verificar sessão do usuário no onboarding',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingViewModelV2',
          additionalData: {'action': 'get_user_session'},
          response: {'error': e.toString()},
        ),
      );

      return Failure(Exception('User not found'));
    }
  }
}
