import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../natural_person/persona_identification/domain/entities/document_model.dart';
import '../natural_person/persona_identification/domain/entities/personal_identification_model.dart';
import '../natural_person/providers/natural_person_providers.dart';
import '../view_models/help_button_viewmodel.dart';

class OnboardingProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<PersonalIdentificationModel>(
        create: (_) => PersonalIdentificationModel(
          documentType: DocumentType.drivingLicense,
          fileModel: PersonalIdentificationFileModel(
            file: null,
            documentNumber: null,
          ),
        ),
      ),
      Provider<HelpButtonViewModel>(
        create: (context) => HelpButtonViewModel(),
      ),
      ...NaturalPersonProviders().execute()
    ];
  }
}
