import 'dart:convert';

import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart' as qi_tech;

import 'package:result_dart/result_dart.dart';

import '../../../../../../design-system/tokens.dart';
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
      final qitechDeviceScanPlugin = qi_tech.FlutterKycQitech();

      await qitechDeviceScanPlugin.startDeviceScan(
        QitechApiKeys.deviceScanKey, 
        documentNumber, 
        sessionId, 
        sessionId, 
        'DEVICE_SCAN', 
        QiTechEnvironmentKeys.deviceScanEnvironment,
        );

  final brandColor = Tokens.colors.brand.s700;
  final argb = brandColor.toARGB32();
  final hex = argb.toRadixString(16).padLeft(8, '0').substring(2);
  final brandColorString = '#$hex';

      final response = await qiTechPlugin.startFaceRecon(
        QitechApiKeys.faceReconKey,
        sessionId,
        brandColorString,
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
