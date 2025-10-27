import 'dart:async';

import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../../../shared/services/event_analytics/mixpanel_event_analytics.dart';
import '../../../../../../support/extensions/general_extensions.dart';
import '../../../../../../support/utils/event_trigger.dart';
import '../../../data/models/onboarding_enums.dart';
import '../../../data/models/save_answers_request.dart';
import '../../../data/repositories/onboarding_repository.dart';
import '../../../view_models/onboarding_viewmodel.dart';
import '../domain/entities/cities_model.dart';
import '../domain/entities/personal_resume_model.dart';
import '../domain/validators/personal_resume_validator.dart';

class PersonalResumeViewModel extends ChangeNotifier {
  late final resumeCommand = Command0(_resume);
  late final citiesCommand = Command1(_getCities);
  late final saveResumeCommand = Command0(_saveResume);
  final OnboardingViewModel onboardingViewModel;

  final ValueNotifier<PersonalResumeModel> personalResumeModelNotifier;

  PersonalResumeModel get personalResumeModel =>
      personalResumeModelNotifier.value;

  set personalResumeModel(PersonalResumeModel value) {
    personalResumeModelNotifier.value = value;
  }

  final PersonalResumeValidator validator;
  final hasRead = ValueNotifier<bool>(false);

  List<City> supportedCities = [];

  void setSupportedCities(List<City> cities) {
    supportedCities = cities;
    notifyListeners();
  }

  final ValueNotifier<City?> _selectedCity = ValueNotifier<City?>(null);
  ValueNotifier<City?> get selectedCity => _selectedCity;

  final OnboardingRepository onboardingRepository;

  PersonalResumeViewModel({
    required this.onboardingRepository,
    required this.personalResumeModelNotifier,
    required this.validator,
    required this.onboardingViewModel,
  });

  void updateRg(String rg) {
    personalResumeModel = personalResumeModel.copyWith(
      personalResumeModelDocuments:
          personalResumeModel.personalResumeModelDocuments.copyWith(rg: rg),
    );
    notifyListeners();
  }

  void updateSelectedCity(City? city) {
    _selectedCity.value = city;

    notifyListeners();
  }

  void updateLocalBirth(String city, String state) {
    personalResumeModel = personalResumeModel.copyWith(
        personalResumeModelComplementaryData:
            personalResumeModel.personalResumeModelComplementaryData.copyWith(
      address: personalResumeModel.personalResumeModelComplementaryData.address
          ?.copyWith(
        city: city,
        state: state,
      ),
    ));
    notifyListeners();
  }

  String aplicarMascaraRG(String rg) {
    final numeros = rg.replaceAll(RegExp(r'\D'), '');
    if (numeros.length != 9) return rg;

    return '${numeros.substring(0, 2)}.${numeros.substring(2, 5)}.${numeros.substring(5, 8)}-${numeros.substring(8)}';
  }

  String aplicarMascaraCPF(String cpf) {
    final numeros = cpf.replaceAll(RegExp(r'\D'), '');
    if (numeros.length != 11) return cpf;

    return '${numeros.substring(0, 3)}.${numeros.substring(3, 6)}.${numeros.substring(6, 9)}-${numeros.substring(9)}';
  }

  void updateBirthDate(String birthDate) {
    personalResumeModel = personalResumeModel.copyWith(
      personalResumeModelComplementaryData: personalResumeModel
          .personalResumeModelComplementaryData
          .copyWith(birthOfDate: birthDate),
    );
    notifyListeners();
  }

  void updateMotherName(String motherName) {
    personalResumeModel = personalResumeModel.copyWith(
      personalResumeModelComplementaryData: personalResumeModel
          .personalResumeModelComplementaryData
          .copyWith(montherName: motherName),
    );
    notifyListeners();
  }

  void updateMaritalStatus(MaritalStatus maritalStatus) {
    personalResumeModel = personalResumeModel.copyWith(
      personalResumeModelComplementaryData: personalResumeModel
          .personalResumeModelComplementaryData
          .copyWith(maritalStatus: maritalStatus),
    );

    if (maritalStatus != MaritalStatus.married) {
      updateMarriedStatus(null);
    }

    final isMarriedAndMarriedStatusNull = maritalStatus ==
            MaritalStatus.married &&
        personalResumeModel.personalResumeModelComplementaryData.marriedStatus
            .isNull();

    if (isMarriedAndMarriedStatusNull) {
      personalResumeModel = personalResumeModel.copyWith(
        personalResumeModelComplementaryData:
            personalResumeModel.personalResumeModelComplementaryData.copyWith(
                marriedStatus: MarriedStatusType.partialCommunityOfProperty),
      );
    }

    notifyListeners();
  }

  void updateMarriedStatus(MarriedStatusType? married) {
    personalResumeModel = personalResumeModel.copyWith(
        personalResumeModelComplementaryData: personalResumeModel
            .personalResumeModelComplementaryData
            .copyWith(marriedStatus: married));

    notifyListeners();
  }

  void updateIsPartner(bool isPartner) {
    personalResumeModel = personalResumeModel.copyWith(
      personalInformationProfessionalStatus: personalResumeModel
          .personalInformationProfessionalStatus
          .copyWith(isPartner: isPartner),
    );
    notifyListeners();
  }

  void updateIsPublicServant(bool isPublicServant) {
    personalResumeModel = personalResumeModel.copyWith(
      personalInformationProfessionalStatus: personalResumeModel
          .personalInformationProfessionalStatus
          .copyWith(isPublicServant: isPublicServant),
    );
    notifyListeners();
  }

  void updateHasMEI(bool hasMEI) {
    personalResumeModel = personalResumeModel.copyWith(
      personalInformationProfessionalStatus: personalResumeModel
          .personalInformationProfessionalStatus
          .copyWith(hasMEI: hasMEI),
    );
    notifyListeners();
  }

  void updateSocialNumber(String cpf) {
    personalResumeModel = personalResumeModel.copyWith(
      personalResumeModelDocuments:
          personalResumeModel.personalResumeModelDocuments.copyWith(cpf: cpf),
    );
    notifyListeners();
  }

  String? get rg => personalResumeModel.personalResumeModelDocuments.rg;

  String? get cpf => personalResumeModel.personalResumeModelDocuments.cpf;

  String? get birthDate =>
      personalResumeModel.personalResumeModelComplementaryData.birthOfDate;

  MaritalStatus get maritalStatus =>
      personalResumeModel.personalResumeModelComplementaryData.maritalStatus ??
      MaritalStatus.single;

  MarriedStatusType? get marriedStatus =>
      personalResumeModel.personalResumeModelComplementaryData.marriedStatus;

  String? get motherName =>
      personalResumeModel.personalResumeModelComplementaryData.montherName;

  String? get _city =>
      personalResumeModel.personalResumeModelComplementaryData.address?.city;

  String? get _state =>
      personalResumeModel.personalResumeModelComplementaryData.address?.state;

  String? get birthLocal => _city == null
      ? null
      : '$_city${_state != null ? ', ${_state!.toString()}' : ''}';

  String get publicServant =>
      personalResumeModel.personalInformationProfessionalStatus.isPublicServant
          ? 'Sou servidor público concursado'
          : 'Não sou servidor público concursado';

  String get hasMEI =>
      personalResumeModel.personalInformationProfessionalStatus.hasMEI
          ? 'Possuo MEI ativo'
          : 'Não possuo MEI ativo';

  String get isPartner =>
      personalResumeModel.personalInformationProfessionalStatus.isPartner
          ? 'Sou sócio em outra(s) empresa(s)'
          : 'Não sou sócio em outra empresa';

  AsyncResult<Unit> _saveResume() async {

    unawaited(MixPanelEventAnalytics().trackEvent(Event.clicou_confirmar_dados_pessoais.name));
    final modelValidator = validator.validate(personalResumeModel);

    if (!modelValidator.isValid) {
      return Failure(
        Exception(
          modelValidator.exceptions.first.message.toString(),
        ),
      );
    }

    String clearDocumentNumber(String documentNumber) {
      return documentNumber.replaceAll(RegExp(r'[^0-9]'), '');
    }

    String? MatrimonialRegime(MarriedStatusType? matrimonialRegime) {
      switch (matrimonialRegime) {
        case MarriedStatusType.partialCommunityOfProperty:
          return 'partialCommunityOfProperty';
        case MarriedStatusType.totalSeparationOfProperty:
          return 'totalSeparationOfProperty';
        case MarriedStatusType.universalCommunityOfProperty:
          return 'universalCommunityOfProperty';

        default:
          return null;
      }
    }

    final request = SaveAnswersRequest(
      currentStep: OpeningStep.userDocumentsCollecting,
      personalInformation: PersonalInformation(
        matrimonialRegime: MatrimonialRegime(personalResumeModel
            .personalResumeModelComplementaryData.marriedStatus),
        motherName: personalResumeModel
            .personalResumeModelComplementaryData.montherName!,
        cpf: clearDocumentNumber(
            personalResumeModel.personalResumeModelDocuments.cpf ?? ''),
        rg: clearDocumentNumber(
            personalResumeModel.personalResumeModelDocuments.rg ?? ''),
        hasMei:
            personalResumeModel.personalInformationProfessionalStatus.hasMEI,
        isPartner:
            personalResumeModel.personalInformationProfessionalStatus.isPartner,
        isPublicServant: personalResumeModel
            .personalInformationProfessionalStatus.isPublicServant,
        birthDate: personalResumeModel
            .personalResumeModelComplementaryData.birthOfDate!,
        maritalStatus: personalResumeModel
            .personalResumeModelComplementaryData.maritalStatus!.text,
        placeOfBirth: personalResumeModel
            .personalResumeModelComplementaryData.address!.city!,
      ),
    );

    final response = await onboardingRepository.saveOpeningStepAnswers(request);

    if (response.isError()) {
      return Failure(Exception('Erro ao salvar informações da empresa'));
    }

    // get current step
    final currentStep = await onboardingRepository.getCurrentOpeningStep();

    if (currentStep.isError()) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    final data = currentStep.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    onboardingViewModel.onboardingModel =
        onboardingViewModel.onboardingModel.copyWith(
      currentStep: data.step,
    );

    notifyListeners();

    return const Success(unit);
  }

  AsyncResult<Unit> _getCities(String filter) async {
    final response =
        await onboardingRepository.getSupportedCities(name: filter);

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar cidades'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar cidades'));
    }

    supportedCities = data
        .map(
          (e) => City(name: e.name, state: e.uf.name),
        )
        .toList();

    notifyListeners();

    return const Success(unit);
  }

  AsyncResult<Unit> _resume() async {
    final userName = onboardingViewModel.user?.name;

    if (userName == null) {
      return Failure(Exception('Erro ao buscar informações do usuário'));
    }

    final response = await onboardingRepository.getOpeningStepAnswers();

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    final maritalStatus = MaritalStatus.values.firstWhere(
      (status) =>
          status.toString() ==
          'MaritalStatus.${data.personalInformation.maritalStatus?.toString()}',
      orElse: () => MaritalStatus.single,
    );

    final isEmptyCPF = data.personalInformation.cpf == null ||
        data.personalInformation.cpf?.isEmpty == true;
    personalResumeModel = personalResumeModel.copyWith(
      personalResumeModelComplementaryData:
          PersonalResumeModelComplementaryData(
        birthOfDate: data.personalInformation.birthDate,
        maritalStatus: maritalStatus,
        montherName: data.personalInformation.motherName,
        address: PersonalResumeModelAddress(
            city: data.personalInformation.placeOfBirth, state: null),
      ),
      name: userName,
      personalInformationProfessionalStatus:
          PersonalInformationProfessionalStatus(
        isPublicServant: data.personalInformation.isPublicServant,
        hasMEI: data.personalInformation.hasMei,
        isPartner: data.personalInformation.isPartner,
      ),
      personalResumeModelDocuments: PersonalResumeModelDocuments(
        rg: data.personalInformation.rg != null
            ? aplicarMascaraRG(data.personalInformation.rg!)
            : null,
        cpf: isEmptyCPF
            ? null
            : aplicarMascaraCPF(data.personalInformation.cpf!),
      ),
    );

    return const Success(unit);
  }
}
