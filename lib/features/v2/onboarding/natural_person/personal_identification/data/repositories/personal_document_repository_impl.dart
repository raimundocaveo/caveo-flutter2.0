import 'dart:io';
import 'package:result_dart/result_dart.dart';
import '../../services/document_service.dart';
import '../../services/ocr_service.dart';
import '../model/process_document_request.dart';
import 'personal_document_repository.dart';

class PersonalDocumentRepositoryImpl implements PersonalDocumentRepository {
  final DocumentService _documentService;

  PersonalDocumentRepositoryImpl(this._documentService);

  @override
  AsyncResult<String> validateDocument(File file) async {
    final response = await _documentService.validateDocument(file);

    if (response.isError()) {
      return Failure(Exception('Document validation failed'));
    }

    final documentNumber = response.getOrNull();

    if (documentNumber == null) {
      return Failure(Exception('Document number is null'));
    }

    return Success(documentNumber);
  }

  @override
  AsyncResult<String> processDocument(ProcessDocumentRequest input) async {
    final response = await _documentService.processDocument(input);

    if (response.isError()) {
      return Failure(Exception('Document validation failed'));
    }

    final documentNumber = response.getOrNull();

    if (documentNumber == null) {
      return Failure(Exception('Document number is null'));
    }

    return Success(documentNumber);
  }
}
