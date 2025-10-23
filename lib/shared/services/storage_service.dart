import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  final FlutterSecureStorage secureStorage;
  StorageService(this.secureStorage);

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
