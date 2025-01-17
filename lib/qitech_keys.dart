import 'package:flutter/foundation.dart';

import '../../.env.dart' as env;

class QitechApiKeys {
  static String get deviceScanKey {
    if(kDebugMode) {
      return env.API_KEY_DEVICE_SCAN_STAGING;
    }

    return env.API_KEY_DEVICE_SCAN_PRODUCTION;
  }

  static String get faceReconKey {
    if(kDebugMode) {
      return env.API_KEY_FACE_RECON_STAGING;
    }

    return env.API_KEY_FACE_RECON_PRODUCTION;
  }
}
