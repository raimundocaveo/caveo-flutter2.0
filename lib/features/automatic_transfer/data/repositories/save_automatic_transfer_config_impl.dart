import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/v2/async_http_client.dart';
import 'save_automatic_transfer_config.dart';

class SaveAutomaticTransferConfigImpl implements SaveAutomaticTransferConfig {
  final AsyncHttpClient client;

  SaveAutomaticTransferConfigImpl({
    required this.client,
  });

  @override
  AsyncResult<Unit> update({required bool isEnabled}) {
    final result = client.patch('/accounts/update-configs', body: {
      'automatic_transfer': isEnabled,
    });

    return result.fold(
      (data) => const Success(unit),
      (error) => Failure(error),
    );
  }
}
