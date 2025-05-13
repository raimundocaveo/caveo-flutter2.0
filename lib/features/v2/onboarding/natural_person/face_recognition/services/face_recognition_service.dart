import 'package:result_dart/result_dart.dart';

class FaceRecognitionServiceImageOutput {
  final String imageKey;
  final String sessionId;

  FaceRecognitionServiceImageOutput({
    required this.imageKey,
    required this.sessionId,
  });

  factory FaceRecognitionServiceImageOutput.fromJson(
      Map<String, dynamic> json) {
    return FaceRecognitionServiceImageOutput(
      imageKey: json['image_key'] as String,
      sessionId: json['session_id'] as String,
    );
  }
}

class FaceRecognitionServiceOutput {
  String? error;
  FaceRecognitionServiceImageOutput? imageOutput;

  FaceRecognitionServiceOutput({
    this.error,
    this.imageOutput,
  });

  factory FaceRecognitionServiceOutput.fromJson(Map<String, dynamic> json) {
    return FaceRecognitionServiceOutput(
      error: json['error'],
      imageOutput: json['error'] != null
          ? null
          : FaceRecognitionServiceImageOutput.fromJson(json),
    );
  }
}

abstract interface class FaceRecognitionService {
  AsyncResult<FaceRecognitionServiceOutput> execute({
    required String sessionId,
    required String documentNumber,
  });
}
