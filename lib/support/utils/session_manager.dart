import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../core/domain/entities/logger_metadata.dart';
import '../../models/user_session.dart';
import '../../shared/services/logger/logger_service.dart';
import '../../shared/services/rum/rum_user_service.dart';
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
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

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
        'userId': map['userId'] ?? map['id'],
        'id': map['userId'] ?? map['id'],
        'resetPassword': map['resetPassword'] == 'true',
      });

      if (_user != null) {
        RumUserService.instance.identifyUser(_user!);
      }
    } on Exception catch (exception, stackTrace) {
      LoggerService.error(
        'Erro ao verificar sessão',
        error: exception,
        metadata: LoggerMetadata(
          resource: 'SessionManager',
          additionalData: {'action': 'verify_session'},
          response: {
            'error_message': exception.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      await _secureStorage.deleteAll();
      _user = null;
      RumUserService.instance.clearUser();
    }
  }

  @override
  Future<void> deleteSessionWithoutRedirect() async {
    final map = _user?.toMap();

    if (map == null) return;

    for (final entry in map.entries) {
      await _secureStorage.delete(key: entry.key);
    }

    RumUserService.instance.clearUser();

    _user = null;
  }

  @override
  Future<void> removeSession() async {
    await deleteSessionWithoutRedirect();

    // Ensure the session is completely cleared before redirecting
    _user = null;

    MobileRouter.redirectToAuthentication();
  }

  @override
  Future<void> saveSession(UserSession user) async {
    _user = user;

    if (_user == null) return;

    final map = user.toMap();

    for (final entry in map.entries) {
      await _secureStorage.write(key: entry.key, value: entry.value.toString());
    }

    RumUserService.instance.identifyUser(user);
  }
}
