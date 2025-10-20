import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import 'package:uuid/uuid.dart';
import '../../../../../../core/domain/entities/logger_metadata.dart';
import '../../../../../../shared/services/logger/logger_service.dart';
import '../../../data/models/onboarding_enums.dart';
import '../../../data/models/save_answers_request.dart';
import '../../../data/repositories/onboarding_repository.dart';
import '../../personal_identification/domain/entities/personal_identification_model.dart';

import '../services/face_recognition_service.dart';

class FaceRecognitionViewModel {
  late final faceRecognitionCommand = Command0(_startFaceRecognition);
  late final getProfileCommand = Command0(_getProfile);
  final OnboardingRepository onboardingRepository;
  final FaceRecognitionService faceRecognition;

  PersonalIdentificationModel _personalIdentificationModel;

  FaceRecognitionViewModel(this.faceRecognition,
      this._personalIdentificationModel, this.onboardingRepository);

  AsyncResult<Unit> _getProfile() async {
    try {
      final answers = await onboardingRepository.getOpeningStepAnswers();

      if (answers.isError()) {
        return Failure(Exception('Failed to get profile'));
      }

      final documentNumber = answers.getOrNull()?.personalInformation.cpf;

      if (documentNumber == null || documentNumber.isEmpty) {
        return Failure(Exception('Document number is null'));
      }

      _personalIdentificationModel = _personalIdentificationModel.copyWith(
        fileModel: _personalIdentificationModel.fileModel.copyWith(
          documentNumber: documentNumber,
        ),
      );

      return const Success(unit);
    } on Exception {
      return Failure(Exception('Failed to get profile'));
    }
  }

  AsyncResult<Unit> _startFaceRecognition() async {
    try {
      await _getProfile();

      final documentNumber =
          _personalIdentificationModel.fileModel.documentNumber;

      if (documentNumber == null || documentNumber.isEmpty) {
        return Failure(Exception('Document number is null'));
      }

      final sessionId = const Uuid().v4();

      final service = await faceRecognition.execute(
        sessionId: sessionId,
        documentNumber: documentNumber,
      );

      final imageKey = service.getOrNull()?.imageOutput?.imageKey;

      if (service.isError() || imageKey == null) {
        return Failure(Exception('Failed to start face recognition'));
      }

      final saveKeyResult = await onboardingRepository.saveOpeningStepAnswers(
        SaveAnswersRequest(
          currentStep: OpeningStep.userFaceRecognition,
          faceRecognition: FaceRecon(key: imageKey, sessionId: sessionId),
        ),
      );

      if (saveKeyResult.isError()) {
        return Failure(Exception('Failed to save face recognition key'));
      }

      return const Success(unit);
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao iniciar reconhecimento facial',
        error: e,
        metadata: LoggerMetadata(
          resource: 'FaceRecognitionViewModel',
          additionalData: {'action': 'start_face_recognition'},
          response: {
            'error_message': e.response?.data?['message'],
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return Failure(Exception('Failed to start face recognition'));
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao iniciar reconhecimento facial',
        error: e,
        metadata: LoggerMetadata(
          resource: 'FaceRecognitionViewModel',
          additionalData: {'action': 'start_face_recognition'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return Failure(Exception('Failed to start face recognition'));
    }
  }
}
