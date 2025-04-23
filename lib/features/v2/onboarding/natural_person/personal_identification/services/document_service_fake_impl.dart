import 'dart:io';

import 'package:result_dart/result_dart.dart';

import 'document_service.dart';

class DocumentServiceFakeImpl implements DocumentService {
  @override
  AsyncResult<String> validateDocument(File file) async {
    await Future.delayed(const Duration(seconds: 2));

    return const Success('1111111111111');
  }
}
