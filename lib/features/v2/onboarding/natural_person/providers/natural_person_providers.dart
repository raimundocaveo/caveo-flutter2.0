import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../face_recognition/providers/face_recognition_providers.dart';
import '../person_resume/providers/person_resume_providers.dart';
import '../personal_identification/domain/entities/document_model.dart';
import '../personal_identification/domain/entities/personal_identification_model.dart';
import '../personal_identification/providers/personal_identification_providers.dart';

class NaturalPersonProviders {
  List<SingleChildWidget> execute() {
    return [
      ChangeNotifierProvider<PersonalIdentificationModel>(
        create: (_) => PersonalIdentificationModel(
          documentType: DocumentType.drivingLicense,
          fileModel: PersonalIdentificationFileModel(
            file: null,
            documentNumber: null,
          ),
        ),
      ),
      ...PersonalIdentificationProviders().execute(),
      ...FaceRecognitionProviders().execute(),
      ...PersonResumeProviders().execute()
    ];
  }
}
