import 'dart:io';
import 'package:result_dart/result_dart.dart';
import 'personal_document_repository.dart';

class PersonalDocumentRepositoryImpl implements PersonalDocumentRepository {
  @override
  AsyncResult<String> validateDocument(File file) async {
    await Future.delayed(const Duration(seconds: 2));

    // return Failure(Exception('Document validation failed'));
    return const Success('1234567890');
  }
}
