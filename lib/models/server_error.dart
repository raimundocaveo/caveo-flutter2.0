import 'package:dio/dio.dart';

import '../support/utils/localize.dart';
import '../support/utils/session_manager.dart';

class ServerError {
  final String? _error;
  final int? _statusCode;
  final bool? _isSubscriptionActive;
  final List<String>? _errors;

  ServerError({String? error, int? statusCode, List<String>? errors, bool? isSubscriptionActive})
      : _error = error,
        _errors = errors,
        _statusCode = statusCode,
        _isSubscriptionActive = isSubscriptionActive;

  ServerError.fromMap(Map<String, dynamic> map)
      : _error = map['error'],
        _statusCode = map['statusCode'],
        _isSubscriptionActive = map['isSubscriptionActive'],
        _errors = List<String>.from(map['errors']?.map((error) => error as String) ?? []);

  String get description {
    return _error ?? _errors?.join(', ') ?? Localize.instance.l10n.requestError;
  }

  int get statusCode {
    return _statusCode ?? 0;
  }

  bool get isSubscriptionActive {
    return _isSubscriptionActive!;
  }
}

extension DioErrorExtension on DioException {
  ServerError asServerError() {
    try {
      final serverError = ServerError.fromMap({
        'error': response?.data['message'],
        'statusCode': response!.statusCode,
      });

      _checkUserNeedsAuthentication(serverError.description);
      return serverError;
    } on TypeError catch (error) {
      return error.asInternalError();
    } on Error catch (error) {
      return error.mapToServerError();
    }
  }

  void _checkUserNeedsAuthentication(String error) {
    if (response?.statusCode == 401) {
      SessionManager.instance.removeSession();
    }
  }
}

extension ErrorExtension on Error {
  ServerError asInternalError() {
    if (this is TypeError) return ServerError(error: Localize.instance.l10n.mappingFailureError);

    return ServerError(error: Localize.instance.l10n.requestError);
  }

  ServerError mapToServerError() {
    final error = this as DioException;

    if (error.type == DioExceptionType.connectionTimeout) {
      return ServerError(error: Localize.instance.l10n.timeoutError);
    }

    if (error.type == DioExceptionType.badResponse) {
      if (error.response?.statusCode == 401) {
        return ServerError(error: Localize.instance.l10n.multipleAccountsLoggedError);
      }
    }

    return ServerError(error: Localize.instance.l10n.requestError);
  }
}
