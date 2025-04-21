import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../view_model/face_recognition.viewmodel.dart';

class FaceRecognitionProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<FaceRecognitionViewModel>(
        create: (context) => FaceRecognitionViewModel(),
      ),
    ];
  }
}
