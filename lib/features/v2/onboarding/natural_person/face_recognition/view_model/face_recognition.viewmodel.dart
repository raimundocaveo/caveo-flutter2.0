import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart' as kyc;
import 'package:uuid/uuid.dart';

import '../../../../../../qitech_keys.dart';

class FaceRecognitionViewModel {
  late final faceRecognitionCommand = Command0(_startFaceRecognition);

  AsyncResult<Unit> _startFaceRecognition() async {
    final plugin = kyc.FlutterKycQitech();

    try {
      await plugin.startFaceRecon(
        QitechApiKeys.faceReconKeyAccountAuthorization,
        const Uuid().v4(),
        '#1D4ED8',
        '#ffffff',
        QiTechEnvironmentKeys.faceReconEnvironment,
        kyc.FaceReconAudioConfiguration.disable,
        true,
        false,
        true,
        true,
        '12345678900',
      );

      return Success(unit);
    } catch (e) {
      return Failure(Exception('Failed to start face recognition: $e'));
    }
  }
}
