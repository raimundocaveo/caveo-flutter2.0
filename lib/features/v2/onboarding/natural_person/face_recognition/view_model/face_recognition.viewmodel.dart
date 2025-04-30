import 'package:flutter/cupertino.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import 'package:uuid/uuid.dart';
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
      final service = await faceRecognition.execute(
        sessionId: const Uuid().v4(),
        documentNumber: documentNumber,
      );

      if (service.isError()) {
        return Failure(Exception('Failed to start face recognition'));
      }

      return const Success(unit);
    } on Exception {
      return Failure(Exception('Failed to start face recognition'));
    }
  }
}
