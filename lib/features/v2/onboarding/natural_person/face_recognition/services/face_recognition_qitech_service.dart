import 'dart:convert';

import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart';

import 'package:result_dart/result_dart.dart';

import '../../../../../../design-system/tokens.dart';
import '../../../../../../qitech_keys.dart';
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
      final qitechKycPlugin = FlutterKycQitech();

      await qitechKycPlugin.startDeviceScan(
        QitechApiKeys.deviceScanKey,
        documentNumber,
        sessionId,
        sessionId,
        'DEVICE_SCAN',
        QiTechEnvironmentKeys.qitechEnvironment,
      );

      final brandColor = Tokens.colors.brand.s700;
      final brandColorString =
          '#${brandColor.value.toRadixString(16).substring(2)}';

      final response = await qitechKycPlugin.startFaceRecon(
        QitechApiKeys.faceReconKey,
        sessionId,
        brandColorString,
        '#ffffff',
        QiTechEnvironmentKeys.qitechEnvironment,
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
