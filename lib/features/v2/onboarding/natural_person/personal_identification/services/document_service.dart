import 'dart:io';

import 'package:result_dart/result_dart.dart';

abstract interface class DocumentService {
  AsyncResult<String> validateDocument(File file);
}
