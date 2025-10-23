import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';

class SimulatorDetector {
  static final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  static Future<bool> get isIOSSimulator async {
    if (!Platform.isIOS) return false;

    try {
      final iosInfo = await _deviceInfo.iosInfo;
      return !iosInfo.isPhysicalDevice;
    } on Exception catch (_) {
      return false;
    }
  }

  static Future<bool> get isAndroidEmulator async {
    if (!Platform.isAndroid) return false;

    try {
      final androidInfo = await _deviceInfo.androidInfo;
      return !androidInfo.isPhysicalDevice;
    } on Exception catch (_) {
      return false;
    }
  }

  static Future<bool> get isSimulator async {
    if (Platform.isIOS) return isIOSSimulator;
    if (Platform.isAndroid) return isAndroidEmulator;
    return false;
  }
}
