import 'package:local_auth/local_auth.dart';

class Biometry {
  static final LocalAuthentication _localAuthentication = LocalAuthentication();

  static Future<bool> _isBiometricAvailable() async {
    final isAvailable = await _localAuthentication.canCheckBiometrics;
    return isAvailable;
  }

  static Future<bool> _authenticate() async {
    return await _localAuthentication.authenticate(
        localizedReason: 'Por favor, faça a autenticação para ir a tela principal ');
  }

  static Future<bool> init() async {
    if (await _isBiometricAvailable()) return await _authenticate();

    return false;
  }
}
