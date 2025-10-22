import 'package:result_dart/result_dart.dart';

import '../../../../shared/models/myself_model.dart';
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
        return Failure(
          myself.exceptionOrNull() ?? Exception('Ocorreu um erro inesperado'),
        );
      }

      final data = myself.getOrNull();

      if (data == null) {
        return Failure(
          Exception('Resposta vazia'),
        );
      }

      return Success(Myself.fromJson(data.data));
    } on Exception {
      return Failure(
        Exception('Erro ao obter dados'),
      );
    }
  }
}
