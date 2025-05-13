import 'dart:io';
import 'package:result_dart/result_dart.dart';

import '../../../../../../shared/services/v2/async_result_client.dart';
import '../data/model/process_document_request.dart';
import '../domain/document_response.dart';
import 'document_service.dart';
import 'ocr_service.dart';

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
  AsyncResult<DocumentResponse> getDocumentData(
      String frontKey, String? backKey) async {
    final response = await _client.get(
      'onboarding/documents/ocr',
      queryParameters: {
        'ocr_front_key': frontKey,
        'ocr_back_key': backKey,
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

  @override
  AsyncResult<String> processDocument(ProcessDocumentRequest input) async {
    try {
      final result = await _client.post('/onboarding/process-document',
          body: {'ocr_key': input.ocrKey, 'base64': input.base64});

      if (result.isError()) {
        return Failure(Exception('Error to process document'));
      }

      final data = result.getOrNull()?.data;

      if (data == null) {
        return Failure(Exception('empty data'));
      }

      return Success(data['cpf']);
    } on Exception {
      return Failure(Exception('Error to process document'));
    }
  }
}
