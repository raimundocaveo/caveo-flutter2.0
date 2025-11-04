import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../core/domain/entities/logger_metadata.dart';
import '../../../../shared/models/myself_model.dart';
import '../../../../shared/services/logger/logger_service.dart';
import '../../../../shared/services/v2/async_result_client.dart';
import 'user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final AsyncResultClient _client;

  UserRepositoryImpl(this._client);

  @override
  AsyncResult<Myself> getMyself() async {
    try {
      final myself = await _client.get('/v3/auth/myself');

      if (myself.isError()) {
        LoggerService.error(
          'Erro ao obter dados do usuário',
          error: myself.exceptionOrNull(),
          metadata: LoggerMetadata(
            resource: 'UserRepositoryImpl',
            additionalData: {
              'error_type': myself.exceptionOrNull()?.runtimeType.toString(),
              'error_message': myself.exceptionOrNull()?.toString(),
            },
          ),
        );

        return Failure(
          myself.exceptionOrNull() ?? Exception('Ocorreu um erro inesperado'),
        );
      }

      final data = myself.getOrNull();

      if (data == null) {
        LoggerService.error(
          'Resposta vazia',
          metadata: const LoggerMetadata(
            resource: 'UserRepositoryImpl',
            additionalData: {
              'error_type': 'empty_response',
              'error_message': 'Resposta vazia',
            },
          ),
        );

        return Failure(Exception('Resposta vazia'));
      }

      // Valida se data.data é um Map antes de tentar fazer o parsing
      if (data.data is! Map<String, dynamic>) {
        final errorMessage =
            data.data?.toString() ?? 'Resposta inválida do servidor';

        LoggerService.error(
          'Resposta do servidor em formato inválido',
          metadata: LoggerMetadata(
            resource: 'UserRepositoryImpl',
            additionalData: {
              'error_type': 'invalid_response_format',
              'error_message': errorMessage,
              'response_type': data.data?.runtimeType.toString(),
              'status_code': data.statusCode,
            },
          ),
        );

        return Failure(Exception(errorMessage));
      }

      return Success(Myself.fromJson(data.data));
    } on DioException catch (e) {
      LoggerService.error(
        'Erro ao obter dados do usuário',
        error: e,
        metadata: LoggerMetadata(
          resource: 'UserRepositoryImpl',
          additionalData: {
            'error_type': e.type.toString(),
            'error_message': e.message ?? 'Unknown network error',
          },
        ),
      );

      return Failure(Exception('Erro ao obter dados do usuário'));
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao obter dados do usuário',
        error: e,
        metadata: LoggerMetadata(
          resource: 'UserRepositoryImpl',
          additionalData: {
            'error_type': e.runtimeType.toString(),
            'error_message': e.toString(),
          },
        ),
      );

      return Failure(Exception('Erro ao obter dados do usuário'));
    }
  }
}
