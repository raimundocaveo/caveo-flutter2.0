import 'dart:io';
import 'package:result_dart/result_dart.dart';

import '../../../../../../shared/services/v2/async_result_client.dart';
import '../domain/document_response.dart';
import 'document_service.dart';

class DocumentServiceImpl implements DocumentService {
  final AsyncResultClient _client;

  DocumentServiceImpl(this._client);

  @override
  AsyncResult<String> validateDocument(File file) async {
    try {
      final response = await _client.post('/document/validate', body: {
        'file': file,
      });

      if (response.isError()) {
        return Failure(Exception('Error to validate document'));
      }

      final data = response.getOrNull()?.data;

      if (data == null) {
        return Failure(Exception('empty data'));
      }

      return data['documentNumber'];
    } on Exception {
      return Failure(Exception('Error to validate document'));
    }
  }

  @override
  AsyncResult<DocumentResponse> getDocumentData(String documentNumber) async {
    final response = await _client.get(
      '/document/data',
      queryParameters: {
        'documentNumber': documentNumber,
      },
    );

    if (response.isError()) {
      return Failure(Exception('Error to get document data'));
    }

    final data = response.getOrNull()?.data;

    if (data == null) {
      return Failure(Exception('empty data'));
    }

    return Success(
      DocumentResponse.fromJson(data),
    );
  }
}
