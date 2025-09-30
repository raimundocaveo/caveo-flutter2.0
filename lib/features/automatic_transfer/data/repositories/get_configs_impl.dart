import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/v2/async_http_client.dart';
import 'get_configs.dart';

class GetAutomaticTransferConfigImpl implements GetAutomaticTransferConfig {
  final AsyncHttpClient client;

  GetAutomaticTransferConfigImpl({required this.client});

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
