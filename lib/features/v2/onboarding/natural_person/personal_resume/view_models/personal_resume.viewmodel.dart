import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../data/repositories/onboarding_repository.dart';
import '../domain/entities/personal_resume_model.dart';

class PersonalResumeViewModel extends ChangeNotifier {
  late final resumeCommand = Command0(_resume);
  PersonalResumeModel personalResumeModel;

  final OnboardingRepository onboardingRepository;

  PersonalResumeViewModel({
    required this.onboardingRepository,
    required this.personalResumeModel,
  });

  String get rg =>
      personalResumeModel.personalResumeModelDocuments.rg ?? 'Não informado';

  String get cpf =>
      personalResumeModel.personalResumeModelDocuments.cpf ?? 'Não informado';

  String get birthDate =>
      personalResumeModel.personalResumeModelComplementaryData.birthData
          ?.toString() ??
      'Não informado';

  String get maritalStatus =>
      personalResumeModel.personalResumeModelComplementaryData.maritalStatus
          ?.toString() ??
      'Não informado';

  String get motherName =>
      personalResumeModel.personalResumeModelComplementaryData.montherName
          ?.toString() ??
      'Não informado';

  String get birthLocal =>
      personalResumeModel.personalResumeModelComplementaryData.address?.city
          ?.toString() ??
      'Não informado';

  String get publicServant =>
      personalResumeModel.personalInformationProfessionalStatus.isPublicServant
          .toString();

  String get hasMEI =>
      personalResumeModel.personalInformationProfessionalStatus.hasMEI
          .toString();

  String get isPartner =>
      personalResumeModel.personalInformationProfessionalStatus.isPartner
          .toString();

  AsyncResult<Unit> _resume() async {
    final response = await onboardingRepository.getOpeningStepAnswers();

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    personalResumeModel =
        personalResumeModel.copyWith(name: data.personalInformation.name);

    notifyListeners();

    return const Success(unit);
  }
}
