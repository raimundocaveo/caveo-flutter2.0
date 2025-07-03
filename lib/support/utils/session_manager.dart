import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:sentry/sentry.dart';

import '../../models/user_session.dart';
import 'mobile_router.dart';

abstract class SessionManagerProtocol {
  UserSession? get user;
  bool get hasSession;

  Future<void> verifySession();
  Future<void> removeSession();
  Future<void> deleteSessionWithoutRedirect();
  Future<void> saveSession(UserSession user);
  FlutterSecureStorage get secureStorage;
}

class SessionManager extends SessionManagerProtocol {
  UserSession? _user;
  static final SessionManagerProtocol instance = SessionManager._();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
  );

  SessionManager._();

  @override
  FlutterSecureStorage get secureStorage => _secureStorage;

  @override
  UserSession? get user => _user;

  @override
  bool get hasSession => _user != null;

  @override
  Future<void> verifySession() async {
    try {
      final map = await _secureStorage.readAll();

      if (map['token'] == null) return;

      _user = UserSession.fromMap({
        'name': map['name'],
        'email': map['email'],
        'token': map['token'],
        'crm': map['crm'],
        'avatar': map['avatar'],
        'userId': map['id'],
        'resetPassword': map['resetPassword'] == 'true',
      });
    } on Exception catch (exception, stackTrace) {
      await Sentry.captureException(exception, stackTrace: stackTrace);
      await _secureStorage.deleteAll();
      _user = null;
    }
  }

  @override
  Future<void> deleteSessionWithoutRedirect() async {
    _user?.toMap().forEach((key, value) async {
      await _secureStorage.delete(key: key);
    });

    _user = null;
  }

  @override
  Future<void> removeSession() async {
    await deleteSessionWithoutRedirect();

    MobileRouter.redirectToAuthentication();
  }

  @override
  Future<void> saveSession(UserSession user) async {
    _user = user;

    user.toMap().forEach((key, value) async {
      await _secureStorage.write(key: key, value: value.toString());
    });
  }
}
