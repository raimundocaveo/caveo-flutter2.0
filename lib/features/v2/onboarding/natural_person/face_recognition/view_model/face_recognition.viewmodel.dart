import 'package:flutter/cupertino.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import 'package:uuid/uuid.dart';
import '../../personal_identification/domain/entities/personal_identification_model.dart';
import '../services/face_recognition_service.dart';

class FaceRecognitionViewModel {
  late final faceRecognitionCommand = Command0(_startFaceRecognition);
  final FaceRecognitionService faceRecognition;

  final PersonalIdentificationModel _personalIdentificationModel;

  FaceRecognitionViewModel(
    this.faceRecognition,
    this._personalIdentificationModel,
  );

  AsyncResult<Unit> _startFaceRecognition() async {
    try {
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
