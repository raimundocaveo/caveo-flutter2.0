import 'package:flutter/foundation.dart';
import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart' as kyc;


import 'config/config_provider.dart';

class QitechApiKeys {
  static String get deviceScanKey {
    return ConfigProvider.instance.apiKeyFaceRecon;
  }

  static String get faceReconKey {
    return ConfigProvider.instance.apiKeyFaceRecon;
  }

  static String get faceReconKeyAccountAuthorization {
    return ConfigProvider.instance.apiKeyFaceRecon;
  }

  static String get ocrKey {
    return ConfigProvider.instance.apiKeyFaceRecon;
  }
}

class QiTechEnvironmentKeys {
  static kyc.CaaSEnvironment get deviceScanEnvironment {
    if (kDebugMode) {
      return kyc.CaaSEnvironment.sandbox;
    }

    return kyc.CaaSEnvironment.production;
  }

  static kyc.CaaSEnvironment get faceReconEnvironment {
    if (kDebugMode) {
      return kyc.CaaSEnvironment.sandbox;
    }

    return kyc.CaaSEnvironment.production;
  }
}
