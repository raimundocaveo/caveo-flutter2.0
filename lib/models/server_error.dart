import 'package:dio/dio.dart';

import '../support/utils/localize.dart';

class ServerError {
  final String? _error;
  final bool? _isSubscriptionActive;
  final List<String>? _errors;

  ServerError({String? error, List<String>? errors, bool? isSubscriptionActive})
      : _error = error,
        _errors = errors,
        _isSubscriptionActive = isSubscriptionActive;

  ServerError.fromMap(Map<String, dynamic> map)
      : _error = map['error'],
        _isSubscriptionActive = map['isSubscriptionActive'],
        _errors = List<String>.from(map['errors']?.map((error) => error as String) ?? []);

  String get description {
    return _error ?? _errors?.join(', ') ?? Localize.instance.l10n.requestError;
  }

  bool get isSubscriptionActive {
    return _isSubscriptionActive!;
  }
}

extension DioErrorExtension on DioError {
  ServerError asServerError() {
    try {
      final serverError = ServerError.fromMap({'error': response!.data['message']});
      return serverError;
    } on TypeError catch (error) {
      return error.asInternalError();
    } on Error catch (error) {
      return error.mapToServerError();
    }
  }
}

extension ErrorExtension on Error {
  ServerError asInternalError() {
    if (this is TypeError) return ServerError(error: Localize.instance.l10n.mappingFailureError);

    return ServerError(error: Localize.instance.l10n.requestError);
  }

  ServerError mapToServerError() {
    final error = this as DioError;

    if (error.type == DioErrorType.connectTimeout) {
      return ServerError(error: Localize.instance.l10n.timeoutError);
    }

    if (error.type == DioErrorType.response) {
      if (error.response?.statusCode == 401) {
        return ServerError(error: Localize.instance.l10n.multipleAccountsLoggedError);
      }
    }

    return ServerError(error: Localize.instance.l10n.requestError);
  }
}
