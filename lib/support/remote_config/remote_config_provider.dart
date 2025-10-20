import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

import 'remote_config_values.dart';

abstract class RemoteConfigProviderProtocol {
  Future<void> initialize();
  String getString(String key);
  bool getBoolean(String key);
  int getInt(String key);
}

class RemoteConfigProvider extends RemoteConfigProviderProtocol {
  static RemoteConfigProviderProtocol instance = RemoteConfigProvider._();

  static FirebaseRemoteConfig get _remoteConfig =>
      FirebaseRemoteConfig.instance;

  RemoteConfigProvider._();

  @override
  Future<void> initialize() async {
    try {
      if (Firebase.apps.isEmpty) {
        debugPrint('Firebase not initialized, skipping Remote Config setup');
        return;
      }

      await _remoteConfig.setDefaults(RemoteConfigValues.defaultValues);
      await _remoteConfig.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(minutes: 1),
        minimumFetchInterval: const Duration(minutes: kDebugMode ? 1 : 120),
      ));
      await _remoteConfig.fetchAndActivate();
      debugPrint('Remote Config initialized successfully');
    } on Exception catch (e) {
      debugPrint('Erro ao inicializar remote config: $e');
    }
  }

  @override
  String getString(String key) {
    return _remoteConfig.getString(key);
  }

  @override
  int getInt(String key) {
    return _remoteConfig.getInt(key);
  }

  @override
  bool getBoolean(String key) {
    return _remoteConfig.getBool(key);
  }
}
