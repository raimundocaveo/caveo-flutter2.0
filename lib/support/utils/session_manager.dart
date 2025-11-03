import 'dart:io';

import 'package:flutter/services.dart';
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
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage(
    aOptions: AndroidOptions(resetOnError: true),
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
      try {
        await _secureStorage.deleteAll();
      } on PlatformException catch (e) {
        if (e.message?.contains('bad base-64') ?? false) {
          if (Platform.isAndroid) {
            await _forceResetSecureStorage();
          }
        } else {
          rethrow;
        }
      }
      _user = null;
      RumUserService.instance.clearUser();
    }
  }

  Future<void> _forceResetSecureStorage() async {
    try {
      await _secureStorage.deleteAll(
        aOptions: AndroidOptions(resetOnError: true),
      );
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao resetar secure storage',
        error: e,
        metadata: const LoggerMetadata(
          resource: 'SessionManager',
          additionalData: {'action': 'force_reset_secure_storage'},
        ),
      );
    }
  }

  @override
  Future<void> deleteSessionWithoutRedirect() async {
    try {
      // Get all stored keys to ensure complete cleanup
      final allKeys = await _secureStorage.readAll();
      
      // List of all possible session keys to delete
      final sessionKeys = [
        'token',
        'refreshToken',
        'id',
        'userId',
        'name',
        'email',
        'crm',
        'avatar',
        'resetPassword',
      ];
      
      // Delete all known session keys
      for (final key in sessionKeys) {
        if (allKeys.containsKey(key)) {
          await _secureStorage.delete(key: key);
        }
      }
      
      // Also delete any keys that exist in storage (catch-all)
      for (final key in allKeys.keys) {
        if (sessionKeys.contains(key) || 
            key.contains('user') || 
            key.contains('token') ||
            key.contains('session')) {
          await _secureStorage.delete(key: key);
        }
      }

      RumUserService.instance.clearUser();

      _user = null;
      
      LoggerService.debug(
        'Sessão deletada completamente',
        metadata: const LoggerMetadata(
          resource: 'SessionManager',
          additionalData: {'action': 'delete_session'},
        ),
      );
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao deletar sessão',
        error: e,
        metadata: const LoggerMetadata(
          resource: 'SessionManager',
          additionalData: {'action': 'delete_session'},
        ),
      );
      // Force clear even if deletion fails
      _user = null;
      RumUserService.instance.clearUser();
    }
  }

  @override
  Future<void> removeSession() async {
    // Ensure complete cleanup before redirecting
    await deleteSessionWithoutRedirect();

    // Double-check: Clear user reference
    _user = null;
    
    // Ensure RUM user is cleared
    RumUserService.instance.clearUser();

    LoggerService.debug(
      'Sessão removida e redirecionando para autenticação',
      metadata: const LoggerMetadata(
        resource: 'SessionManager',
        additionalData: {'action': 'remove_session'},
      ),
    );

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
