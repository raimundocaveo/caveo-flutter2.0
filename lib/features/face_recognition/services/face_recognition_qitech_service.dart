import 'dart:convert';

import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../design-system/tokens.dart';
import '../../../../qitech_keys.dart';
import '../../../support/utils/simulator_detector.dart';
import 'face_recognition_service.dart';

class FaceRecognitionQiTechService implements FaceRecognitionService {
  final FlutterKycQitech qiTechPlugin;

  FaceRecognitionQiTechService() : qiTechPlugin = FlutterKycQitech();

  @override
  AsyncResult<FaceRecognitionServiceOutput> execute({
    required String sessionId,
    required String documentNumber,
  }) async {
    try {
      final isSumilator = await SimulatorDetector.isSimulator;

      if (isSumilator) {
        return Success(
          FaceRecognitionServiceOutput(
            imageOutput: FaceRecognitionServiceImageOutput(
              imageKey: 'image_key',
              sessionId: sessionId,
            ),
          ),
        );
      }

      await qiTechPlugin.startDeviceScan(
        QitechApiKeys.deviceScanKey,
        documentNumber,
        sessionId,
        sessionId,
        'DEVICE_SCAN',
        QiTechEnvironmentKeys.faceReconEnvironment,
      );

      final brandColor = Tokens.colors.brand.s700.value.toRadixString(16);

      final response = await qiTechPlugin.startFaceRecon(
        QitechApiKeys.faceReconKey,
        sessionId,
        '#${brandColor.substring(2)}',
        '#ffffff',
        QiTechEnvironmentKeys.faceReconEnvironment,
        FaceReconAudioConfiguration.disable,
        true,
        false,
        true,
        false,
        documentNumber,
      );

      if (response == null) {
        return Failure(Exception('Response is null'));
      }

      final output = FaceRecognitionServiceOutput(
        imageOutput: FaceRecognitionServiceImageOutput(
          imageKey: jsonDecode(response)['image_key'],
          sessionId: sessionId,
        ),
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
