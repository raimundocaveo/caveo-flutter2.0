import 'package:flutter/foundation.dart';
import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart';

import '../../.env.dart' as env;

class QitechApiKeys {
  static String get deviceScanKey {
    if (kDebugMode) {
      return env.API_KEY_DEVICE_SCAN_STAGING;
    }

    return env.API_KEY_DEVICE_SCAN_PRODUCTION;
  }

  static String get faceReconKey {
    if (kDebugMode) {
      return env.API_KEY_FACE_RECON_STAGING;
    }

    return env.API_KEY_FACE_RECON_PRODUCTION;
  }

  static String get faceReconKeyAccountAuthorization {
    if (kDebugMode) {
      return env.API_KEY_FACE_RECON_ACCOUNT_AUTHORIZATION_STAGING;
    }

    return env.API_KEY_FACE_RECON_ACCOUNT_AUTHORIZATION_PRODUCTION;
  }

  static String get ocrKey {
    if (kDebugMode) {
      return env.API_KEY_OCR_STAGING;
    }

    return env.API_KEY_OCR_PRODUCTION;
  }
}

class QiTechEnvironmentKeys {
  static CaaSEnvironment get qitechEnvironment {
    return kDebugMode ? CaaSEnvironment.sandbox : CaaSEnvironment.production;
  }
}
