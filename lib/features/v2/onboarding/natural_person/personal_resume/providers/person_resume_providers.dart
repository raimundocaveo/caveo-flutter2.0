import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../data/repositories/onboarding_repository.dart';
import '../../../view_models/onboarding_viewmodel.dart';
import '../domain/entities/personal_resume_model.dart';
import '../domain/validators/personal_resume_validator.dart';
import '../view_models/personal_resume.viewmodel.dart';

class PersonResumeProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<PersonalResumeModel>(
        create: (_) => const PersonalResumeModel(
          name: 'Mariana da Silva',
          personalResumeModelDocuments:
              PersonalResumeModelDocuments(cpf: null, rg: null),
          personalInformationProfessionalStatus:
              PersonalInformationProfessionalStatus(
            isPublicServant: false,
            hasMEI: false,
            isPartner: false,
          ),
          personalResumeModelComplementaryData:
              PersonalResumeModelComplementaryData(
            birthOfDate: null,
            maritalStatus: MaritalStatus.single,
            montherName: null,
            address: PersonalResumeModelAddress(
              city: null,
              state: null,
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
          personalResumeModelNotifier:
              ValueNotifier(context.read<PersonalResumeModel>()),
          validator: context.read<PersonalResumeValidator>(),
          onboardingViewModel: context.read<OnboardingViewModel>(),
        ),
      ),
    ];
  }
}
