import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  final secureStorage = FlutterSecureStorage();
  final Future<SharedPreferences> preferences = SharedPreferences.getInstance();

  Future<dynamic> getValue({String key}) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.get(key);
  }

  Future<bool> setValue({String key, dynamic value}) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();

    if (value is String) return preferences.setString(key, value);
    if (value is bool) return preferences.setBool(key, value);
    if (value is double) return preferences.setDouble(key, value);
    if (value is int) return preferences.setInt(key, value);
    if (value is List<String>) return preferences.setStringList(key, value);

    return false;
  }

  Future<String> getSecureValue({String key}) async {
    return secureStorage.read(key: key);
  }

  Future<bool> setSecureValue({String key, dynamic value}) async {
    await secureStorage.write(key: key, value: value);
    return true;
  }

  Future<bool> deleteSecureValue({String key}) async {
    await secureStorage.delete(key: key);
    return true;
  }
}
