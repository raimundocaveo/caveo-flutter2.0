import 'dart:io';
import 'package:result_dart/result_dart.dart';
import '../model/process_document_request.dart';

abstract interface class PersonalDocumentRepository {
  AsyncResult<String> validateDocument(File file);
  AsyncResult<String> processDocument(ProcessDocumentRequest response);
}
