import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

class FaceRecognitionViewModel {
  late final faceRecognitionCommand = Command0(_startFaceRecognition);

  AsyncResult<Unit> _startFaceRecognition() async {
    return const Success(unit);
  }
}
