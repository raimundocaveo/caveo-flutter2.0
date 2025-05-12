import 'dart:convert';

import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart' as qi_tech;
import 'package:result_dart/result_dart.dart';
import 'package:uuid/uuid.dart';

import '../../../../../../qitech_keys.dart';
import 'face_recognition_service.dart';

class FaceRecognitionQiTechService implements FaceRecognitionService {
  final qi_tech.FlutterKycQitech qiTechPlugin;

  FaceRecognitionQiTechService() : qiTechPlugin = qi_tech.FlutterKycQitech();

  @override
  AsyncResult<FaceRecognitionServiceOutput> execute({
    required String sessionId,
    required String documentNumber,
  }) async {
    try {
      final response = await qiTechPlugin.startFaceRecon(
        QitechApiKeys.faceReconKeyAccountAuthorization,
        const Uuid().v4(),
        '#1D4ED8',
        '#ffffff',
        QiTechEnvironmentKeys.faceReconEnvironment,
        qi_tech.FaceReconAudioConfiguration.disable,
        true,
        false,
        true,
        false,
        documentNumber,
      );

      if (response == null) {
        return Failure(Exception('Response is null'));
      }

      final output = FaceRecognitionServiceOutput.fromJson(
        jsonDecode(response),
      );

      if (output.error != null) {
        return Failure(Exception('Error: ${output.error}'));
      }

      return Success(output);
    } on Exception catch (e) {
      return Failure(Exception('Failed to start face recognition: $e'));
    }
  }
}
