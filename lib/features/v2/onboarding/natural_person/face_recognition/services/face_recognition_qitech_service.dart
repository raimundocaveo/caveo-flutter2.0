import 'dart:convert';

import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart';

import 'package:result_dart/result_dart.dart';

import '../../../../../../config/config_provider.dart';
import '../../../../../../design-system/tokens.dart';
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
        ConfigProvider.instance.apiKeyDeviceScan,
        documentNumber,
        sessionId,
        sessionId,
        'DEVICE_SCAN',
        ConfigProvider.instance.qitechEnvironment,
      );

      final brandColor = Tokens.colors.brand.s700;
      final argb = brandColor.toARGB32();
      final hex = argb.toRadixString(16).padLeft(8, '0').substring(2);
      final brandColorString = '#$hex';

      final response = await qitechKycPlugin.startFaceRecon(
        ConfigProvider.instance.apiKeyFaceRecon,
        sessionId,
        brandColorString,
        '#ffffff',
        ConfigProvider.instance.qitechEnvironment,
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
