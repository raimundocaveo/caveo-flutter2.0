import 'package:result_dart/result_dart.dart';

import '../domain/entities/document_model.dart';

class OCRServiceResponse {
  DocumentType documentType;
  String? back;
  String? front;

  OCRServiceResponse({
    required this.documentType,
    required this.back,
    required this.front,
  });
}

class OCRServiceOutput {
  String? error;
  OCRServiceResponse? documentRecognitionResponse;

  OCRServiceOutput({
    this.error,
    this.documentRecognitionResponse,
  }) {
    if (error != null && documentRecognitionResponse == null) {
      throw ArgumentError(
          'documentRecognitionResponse cannot be null when error is not null');
    }
  }
}

abstract interface class OCRService {
  AsyncResult<OCRServiceOutput> execute({
    required DocumentType type,
    required String sessionId,
  });
}
