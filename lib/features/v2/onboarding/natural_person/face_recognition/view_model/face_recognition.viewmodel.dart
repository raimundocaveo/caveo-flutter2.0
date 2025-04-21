import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import 'package:uuid/uuid.dart';
import '../services/face_recognition_service.dart';

class FaceRecognitionViewModel {
  late final faceRecognitionCommand = Command0(_startFaceRecognition);
  final FaceRecognitionService faceRecognition;

  FaceRecognitionViewModel({
    required this.faceRecognition,
  });

  AsyncResult<Unit> _startFaceRecognition() async {
    final service = await faceRecognition.execute(
        sessionId: const Uuid().v4(), documentNumber: '12345678900');

    if (service is Success) {
      return const Success(unit);
    } else {
      return Failure(Exception('Failed to start face recognition'));
    }
  }
}
