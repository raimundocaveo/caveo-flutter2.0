import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  final secureStorage = const FlutterSecureStorage();
  final Future<SharedPreferences> preferences = SharedPreferences.getInstance();

  Future<dynamic> getValue({required String key}) async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.get(key);
  }

  Future<bool> setValue({required String key, dynamic value}) async {
    final preferences = await SharedPreferences.getInstance();

    if (value is String) return preferences.setString(key, value);
    if (value is bool) return preferences.setBool(key, value);
    if (value is double) return preferences.setDouble(key, value);
    if (value is int) return preferences.setInt(key, value);
    if (value is List<String>) return preferences.setStringList(key, value);

    return false;
  }

  Future<String?> getSecureValue({required String key}) async {
    return secureStorage.read(key: key);
  }

  Future<bool> setSecureValue({required String key, dynamic value}) async {
    await secureStorage.write(key: key, value: value);
    return true;
  }

  Future<bool> deleteSecureValue({required String key}) async {
    await secureStorage.delete(key: key);
    return true;
  }
}
