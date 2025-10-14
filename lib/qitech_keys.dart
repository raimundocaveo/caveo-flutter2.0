import 'package:flutter/foundation.dart';
import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart' as kyc;
import 'package:qitech_device_scan/qitech_device_scan.dart' as device_scan;

// Migrado para novo padrão: variáveis via dart-define

class QitechApiKeys {
  static String get deviceScanKey {
    return const String.fromEnvironment('API_KEY_DEVICE_SCAN');
  }

  static String get faceReconKey {
    return const String.fromEnvironment('API_KEY_FACE_RECON');
  }

  static String get faceReconKeyAccountAuthorization {
    return const String.fromEnvironment('API_KEY_FACE_RECON_ACCOUNT_AUTHORIZATION');
  }

  static String get ocrKey {
    return const String.fromEnvironment('API_KEY_OCR');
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
