import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../models/user.dart';
import 'mobile_router.dart';

abstract class SessionManagerProtocol {
  User? get user;
  bool get hasSession;

  Future<void> verifySession();
  Future<void> removeSession();
  Future<void> saveSession(User user);
  Future<void> expireSession({required String error});
}

class SessionManager extends SessionManagerProtocol {
  User? _user;
  static final SessionManagerProtocol instance = SessionManager._();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  SessionManager._();

  @override
  User? get user => _user;

  @override
  bool get hasSession => _user != null;

  @override
  Future<void> verifySession() async {
    final map = await _secureStorage.readAll();

    if (map['token'] == null) return;

    _user = User.fromMap({
      'name': map['name'],
      'email': map['email'],
      'token': map['token'],
      'crm': map['crm'],
      'phone': map['phone'],
    });
  }

  @override
  Future<void> removeSession() async {
    _user?.toMap().forEach((key, value) async {
      await _secureStorage.delete(key: key);
    });

    _user = null;

    MobileRouter.redirectToAuthentication();
  }

  @override
  Future<void> expireSession({required String error}) async {
    _user = null;
    await _secureStorage.deleteAll();
    MobileRouter.expireSession(error: error);
  }

  @override
  Future<void> saveSession(User user) async {
    _user = user;

    user.toMap().forEach((key, value) async {
      await _secureStorage.write(key: key, value: value);
    });
  }
}
