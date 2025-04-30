import 'dart:io';

import 'package:result_dart/result_dart.dart';

import '../domain/document_response.dart';
import 'ocr_service.dart';

abstract interface class DocumentService {
  AsyncResult<String> validateDocument(File file);
  AsyncResult<DocumentResponse> getDocumentData(
      String frontkey, String? backKey);
  AsyncResult<String> processDocument(OCRServiceResponse response);
}
