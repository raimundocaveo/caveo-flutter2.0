import 'dart:convert';

import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart' as qi_tech;
import 'package:qitech_device_scan/qitech_device_scan.dart' as device_scan;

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
      final qitechDeviceScanPlugin = device_scan.QitechDeviceScan();

      await qitechDeviceScanPlugin.startDeviceScan(
        mobileToken: QitechApiKeys.deviceScanKey,
        environment: QiTechEnvironmentKeys.deviceScanEnvironment,
        sessionId: sessionId,
        eventType: 'DEVICE_SCAN',
        eventId: sessionId,
        documentNumber: documentNumber,
      );

      final brandColor = Tokens.colors.brand.s700;
      final brandColorString =
          '#${brandColor.value.toRadixString(16).substring(2)}';

      final response = await qiTechPlugin.startFaceRecon(
        QitechApiKeys.faceReconKeyAccountAuthorization,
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
