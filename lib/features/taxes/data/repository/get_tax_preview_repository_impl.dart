import 'package:flutter/widgets.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/v2/async_http_client.dart';
import 'get_tax_preview_repository.dart';

class GetTaxPreviewRepositoryImpl implements GetTaxPreviewRepository {
  final AsyncHttpClient client;

  GetTaxPreviewRepositoryImpl({required this.client});

  @override
  AsyncResult<double> getTaxPreview(String documentNumber) async {
    final documentWithoutMask = documentNumber.replaceAll(RegExp(r'\D'), '');
    try {
      final response = await client.get('/tax/$documentWithoutMask/preview');

      debugPrint(response.getOrNull()?.data?.toString());

      final data = response.getOrNull()?.data?['value'] as double?;
      if (data != null) {
        return Success(data);
      } else {
        return Failure(Exception('Erro ao ao obter a prévia de impostos'));
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }
}
