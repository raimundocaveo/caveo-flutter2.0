import 'dart:io';
import 'package:result_dart/result_dart.dart';

import '../../services/ocr_service.dart';

abstract interface class PersonalDocumentRepository {
  AsyncResult<String> validateDocument(File file);
  AsyncResult<String> processDocument(OCRServiceResponse response);
}
