import 'package:local_auth/local_auth.dart';

class LocalAuthManager {
  static final LocalAuthManager _instance = LocalAuthManager._();

  LocalAuthManager._();

  static LocalAuthManager get instance => _instance;

  static final LocalAuthentication _localAuthentication = LocalAuthentication();

  static Future<bool> _isBiometricAvailable() async {
    final isAvailable = await _localAuthentication.canCheckBiometrics;
    return isAvailable;
  }

  Future<bool> authenticate() async {
    if (await _isBiometricAvailable()) {
      return await _localAuthentication.authenticate(
        localizedReason: 'Por favor, faça a autenticação para ir a tela principal ',
      );
    }

    return false;
  }
}
