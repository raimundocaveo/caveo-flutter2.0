import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../../../../../../shared/services/v2/async_http_client.dart';
import '../../../../../auth/services/auth_storage.dart';
import '../data/repositories/personal_document_repository.dart';
import '../data/repositories/personal_document_repository_impl.dart';

import '../domain/entities/personal_identification_model.dart';
import '../services/document_service.dart';
import '../services/document_service_impl.dart';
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
      Provider<DocumentService>(
          create: (context) => DocumentServiceImpl(AsyncHttpClient(
              type: HttpClientType.painelAdmin,
              authStorage: context.read<AuthStorage>()))),
      Provider<PersonalDocumentRepository>(
        create: (context) => PersonalDocumentRepositoryImpl(
          context.read<DocumentService>(),
        ),
      ),
      Provider<DocumentValidatedViewModel>(
        create: (context) => DocumentValidatedViewModel(
          context.read<DocumentService>(),
          context.read<PersonalIdentificationModel>(),
        ),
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
