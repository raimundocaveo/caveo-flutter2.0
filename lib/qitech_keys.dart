import 'package:flutter/foundation.dart';
import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart' as kyc;
import 'package:qitech_device_scan/qitech_device_scan.dart' as device_scan;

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
  static device_scan.CaaSEnvironment get deviceScanEnvironment {
    if (kDebugMode) {
      return device_scan.CaaSEnvironment.sandbox;
    }

    return device_scan.CaaSEnvironment.production;
  }

  static kyc.CaaSEnvironment get faceReconEnvironment {
    if (kDebugMode) {
      return kyc.CaaSEnvironment.sandbox;
    }

    return kyc.CaaSEnvironment.production;
  }
}
