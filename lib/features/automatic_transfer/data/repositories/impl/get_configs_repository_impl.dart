import 'package:result_dart/result_dart.dart';
import '../../../../../shared/services/v2/async_http_client.dart';
import '../repository.dart';

class GetAutomaticTransferConfigRepositoryImpl
    implements GetAutomaticTransferConfigRepository {
  final AsyncHttpClient client;

  GetAutomaticTransferConfigRepositoryImpl({required this.client});

  @override
  AsyncResult<bool> execute() async {
    final result = await client.get('/accounts/get-configs');

    return result.fold(
      (data) {
        final isEnabled = data.data['automatic_transfer'] as bool? ?? false;
        return Success(isEnabled);
      },
      (error) => Failure(error),
    );
  }
}
