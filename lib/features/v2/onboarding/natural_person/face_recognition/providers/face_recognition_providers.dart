import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../persona_identification/domain/entities/personal_identification_model.dart';
import '../services/face_recognition_qitech_service.dart';
import '../services/face_recognition_service.dart';
import '../view_model/face_recognition.viewmodel.dart';

class FaceRecognitionProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<FaceRecognitionService>(
          create: (context) => FaceRecognitionQiTechService()),
      Provider<FaceRecognitionViewModel>(
        create: (context) => FaceRecognitionViewModel(
          faceRecognition: context.read<FaceRecognitionService>(),
          personalIdentificationModel:
              context.read<PersonalIdentificationModel>(),
        ),
      ),
    ];
  }
}
