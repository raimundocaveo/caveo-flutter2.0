import 'dart:io';
import 'package:result_dart/result_dart.dart';
import 'personal_document_repository.dart';

class PersonalDocumentRepositoryImpl implements PersonalDocumentRepository {
  @override
  AsyncResult<bool> validateDocument(File file) async {
    await Future.delayed(const Duration(seconds: 3));

    return const Success(true);
  }
}
