import 'dart:io';

import 'package:result_dart/src/types.dart';

import '../../../../../../shared/services/v2/async_result_client.dart';
import '../domain/document_response.dart';
import 'document_service.dart';

class DocumentServiceImpl implements DocumentService {
  final AsyncResultClient _client;

  DocumentServiceImpl(this._client);

  @override
  AsyncResult<String> validateDocument(File file) {
    throw UnimplementedError();
  }

  @override
  AsyncResult<DocumentResponse> getDocumentData(String documentNumber) {
    throw UnimplementedError();
  }
}
