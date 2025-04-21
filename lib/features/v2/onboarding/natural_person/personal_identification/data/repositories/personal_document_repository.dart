import 'dart:io';

import 'package:result_dart/result_dart.dart';

abstract interface class PersonalDocumentRepository {
  AsyncResult<String> validateDocument(File file);
}
