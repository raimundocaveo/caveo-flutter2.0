import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../data/repositories/onboarding_repository.dart';
import '../domain/entities/personal_resume_model.dart';
import '../domain/validators/personal_resume_validator.dart';
import '../view_models/personal_resume.viewmodel.dart';

class PersonResumeProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<PersonalResumeModel>(
        create: (_) => const PersonalResumeModel(
          name: 'Mariana da Silva',
          personalResumeModelDocuments: PersonalResumeModelDocuments(
            rg: '98.765.432-1',
            cpf: '987.654.321-00',
          ),
          personalInformationProfessionalStatus:
              PersonalInformationProfessionalStatus(
            isPublicServant: false,
            hasMEI: false,
            isPartner: false,
          ),
          personalResumeModelComplementaryData:
              PersonalResumeModelComplementaryData(
            birthOfDate: '1990-01-01',
            maritalStatus: MaritalStatus.single,
            montherName: 'Ivaneide',
            address: PersonalResumeModelAddress(
              city: 'São Paulo',
              state: 'SP',
            ),
          ),
        ),
      ),
      Provider<PersonalResumeValidator>(
        create: (context) => PersonalResumeValidator(),
      ),
      ChangeNotifierProvider<PersonalResumeViewModel>(
        create: (context) => PersonalResumeViewModel(
          onboardingRepository: context.read<OnboardingRepository>(),
          personalResumeModel: context.read<PersonalResumeModel>(),
          validator: context.read<PersonalResumeValidator>(),
        ),
      ),
    ];
  }
}
