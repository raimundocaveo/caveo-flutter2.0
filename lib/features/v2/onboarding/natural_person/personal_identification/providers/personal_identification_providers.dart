import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../data/repositories/personal_document_repository.dart';
import '../data/repositories/personal_document_repository_impl.dart';

import '../domain/entities/personal_identification_model.dart';
import '../services/ocr_qitech.dart';
import '../services/ocr_service.dart';
import '../view_models/document_validated_viewmodel.dart';
import '../view_models/personal_identification_viewmodel.dart';

class PersonalIdentificationProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<OCRService>(
        create: (context) => OCRQitechImpl(),
      ),
      Provider<PersonalDocumentRepository>(
        create: (context) => PersonalDocumentRepositoryImpl(),
      ),
      Provider<DocumentValidatedViewModel>(
        create: (context) => DocumentValidatedViewModel(),
      ),
      ChangeNotifierProvider<PersonalIdentificationViewModel>(
        create: (context) => PersonalIdentificationViewModel(
          context.read<PersonalDocumentRepository>(),
          context.read<OCRService>(),
          context.read<PersonalIdentificationModel>(),
        ),
      ),
    ];
  }
}
