import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import 'config/config_provider.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web - '
        'you can reconfigure this by running the FlutterFire CLI again.',
      );
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static FirebaseOptions get android {
    final config = ConfigProvider.instance;
    return FirebaseOptions(
      apiKey: config.firebaseAndroidApiKey,
      appId: config.firebaseAndroidAppId,
      messagingSenderId: config.firebaseAndroidMessagingSenderId,
      projectId: config.firebaseAndroidProjectId,
      storageBucket: config.firebaseAndroidStorageBucket,
    );
  }

  static FirebaseOptions get ios {
    final config = ConfigProvider.instance;
    return FirebaseOptions(
      apiKey: config.firebaseIosApiKey,
      appId: config.firebaseIosAppId,
      messagingSenderId: config.firebaseIosMessagingSenderId,
      projectId: config.firebaseIosProjectId,
      storageBucket: config.firebaseIosStorageBucket,
      iosBundleId: config.firebaseIosBundleId,
    );
  }
}
