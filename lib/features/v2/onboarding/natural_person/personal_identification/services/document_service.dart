import 'dart:io';

import 'package:result_dart/result_dart.dart';

import '../data/model/process_document_request.dart';
import '../domain/document_response.dart';

abstract interface class DocumentService {
  AsyncResult<String> validateDocument(File file);
  AsyncResult<DocumentResponse> getDocumentData(
      String frontkey, String? backKey);
  AsyncResult<String> processDocument(ProcessDocumentRequest input);
}
