import 'package:provider/single_child_widget.dart';
import '../face_recognition/providers/face_recognition_providers.dart';
import '../persona_identification/providers/personal_identification_providers.dart';

class NaturalPersonProviders {
  List<SingleChildWidget> execute() {
    return [
      ...PersoanlIdentificationProviders().execute(),
      ...FaceRecognitionProviders().execute()
    ];
  }
}
