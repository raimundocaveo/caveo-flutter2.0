import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import 'package:uuid/uuid.dart';
import '../../persona_identification/domain/entities/personal_identification_model.dart';
import '../services/face_recognition_service.dart';

class FaceRecognitionViewModel {
  late final faceRecognitionCommand = Command0(_startFaceRecognition);
  final FaceRecognitionService faceRecognition;
  final PersonalIdentificationModel personalIdentificationModel;

  FaceRecognitionViewModel({
    required this.faceRecognition,
    required this.personalIdentificationModel,
  });

  AsyncResult<Unit> _startFaceRecognition() async {
    if (personalIdentificationModel.fileModel.documentNumber.isEmpty) {
      return Failure(Exception('ID card is not supported'));
    }
    final service = await faceRecognition.execute(
        sessionId: const Uuid().v4(), documentNumber: '12345678900');

    if (service is Success) {
      return const Success(unit);
    } else {
      return Failure(Exception('Failed to start face recognition'));
    }
  }
}
