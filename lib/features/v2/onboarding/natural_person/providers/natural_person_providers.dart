import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../domain/entities/personal_identification_model.dart';
import '../view_models/personal_identification_viewmodel.dart';

class NaturalPersonProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<PersonalIdentificationModel>(
        create: (_) => PersonalIdentificationModel(
          documentType: DocumentType.drivingLicense,
          fileModel: PersonalIdentificationFileModel(),
        ),
      ),
      ChangeNotifierProvider<PersonalIdentificationViewModel>(
        create: (context) => PersonalIdentificationViewModel(
          personalIdentificationModel:
              context.read<PersonalIdentificationModel>(),
        ),
      ),
    ];
  }
}
