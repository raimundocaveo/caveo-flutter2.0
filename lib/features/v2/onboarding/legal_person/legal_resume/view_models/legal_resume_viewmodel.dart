import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../../../shared/services/address/address-service.dart';
import '../../../../../../shared/services/event_analytics/mixpanel_event_analytics.dart';
import '../../../../../../shared/services/virtual-office-contract/virtual-office-contract-service.dart';
import '../../../../../../support/extensions/files_extension.dart';
import '../../../../../../support/utils/event_trigger.dart';
import '../../../../../terms/data/enums/terms_kind_enum.dart';
import '../../../../../terms/repositories/terms_repository.dart';
import '../../../data/models/get_opening_cities_response.dart';
import '../../../data/models/onboarding_enums.dart';
import '../../../data/models/save_answers_request.dart';
import '../../../data/repositories/onboarding_repository.dart';
import '../../../view_models/onboarding_viewmodel.dart';
import '../../domain/models/legal_person.dart';
import '../data/exceptions/not_supported_city_exception.dart';
import '../data/exceptions/not_supported_city_with_priority_exception.dart';
import '../data/exceptions/not_supported_state_exception.dart';

class LegalResumeViewModel extends ChangeNotifier {
  late final loadCommand = Command0(_loadCommand);
  late final loadCitiesCommand = Command2(_loadCitiesCommand);
  late final editOpeningAddressCommand = Command1(_editOpeningAddressCommand);
  late final getVirtualOfficeContractCommand =
      Command0(_handleGetVirtualOfficeContract);
  late final saveCommand = Command0(_saveCommand);
  late final updateZipCodeCommand = Command1(_updateZipCode);

  final OnboardingViewModel onboardingViewModel;

  LegalPerson _legalPerson;

  LegalPerson get legalPerson => _legalPerson;

  final OnboardingRepository _onboardingRepository;
  final VirtualOfficeContractService virtualOfficeContractService;
  final AddressService addressService;
  final TermsRepository _termsRepository;

  LegalResumeViewModel({
    required LegalPerson legalPerson,
    required OnboardingRepository onboardingRepository,
    required this.onboardingViewModel,
    required this.virtualOfficeContractService,
    required this.addressService,
    required TermsRepository termsRepository,
  })  : _legalPerson = legalPerson,
        _onboardingRepository = onboardingRepository,
        _termsRepository = termsRepository;

  AsyncResult<Unit> _loadCommand() async {
    final response = await _onboardingRepository.getOpeningStepAnswers();

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    final userName = onboardingViewModel.user?.name;

    if (userName == null) {
      return Failure(Exception('Erro ao buscar informações do usuário'));
    }

    final name = userName.split(RegExp(r'\s+'));

    final firstName = name.elementAtOrNull(0) ?? '';

    final lastName = name.elementAtOrNull(1) ?? '';

    final lastNameTrimmed = lastName.trim();
    final fullName = '$firstName $lastNameTrimmed';

    updateEnterpriseTradingName(
      '$fullName Serviços Médicos',
    );

    updateEnterpriseLegalName('$userName LTDA');

    final city = data.enterpriseInformation.address?.city ?? '';
    final state = data.enterpriseInformation.address?.state ?? '';

    final isResidentialAvailable =
        await updateResidentialAvailabilty(city, state)
            .fold((output) => output, (_) => false);

    updateEnterpriseOpeningAddress(
      EnterpriseAddress(
        addressType: data.enterpriseInformation.address?.addressType ??
            EnterprisePropertyType.virtualOffice,
        city: city,
        isResidentialAvailable: isResidentialAvailable,
        state: state,
        street: data.enterpriseInformation.address?.street ?? '',
        number: data.enterpriseInformation.address?.number ?? '',
        neighborhood: data.enterpriseInformation.address?.neighborhood ?? '',
        zipCode: data.enterpriseInformation.address?.zipCode ?? '',
        complement: data.enterpriseInformation.address?.complement ?? '',
      ),
    );

    updateEnterpriseAddressType(
      EnterpriseAddressType.virtualCaveo,
    );

    notifyListeners();

    return const Success(unit);
  }

  void updateEnterprisePropertyType(
    EnterprisePropertyType propertyType,
  ) {
    _legalPerson = _legalPerson.copyWith(enterprisePropertyType: propertyType);
    notifyListeners();
  }

  AsyncResult<Unit> _loadCitiesCommand(
    String? uf,
    String? name,
  ) async {
    final response = await _onboardingRepository.getOpeningCities(
      name: name,
      uf: uf,
    );

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    _cities = data.cities;

    notifyListeners();

    return const Success(unit);
  }

  AsyncResult<Unit> _editOpeningAddressCommand(String selectedCityId) async {
    final city = _cities.firstWhere(
      (cityData) => cityData.id.toString() == selectedCityId,
    );

    if (!city.state.isSupported) {
      return Failure(NotSupportedStateException(
        city.state.name,
      ));
    }

    if (!city.isSupported) {
      final priorityCity = city.state.priorityCity;

      if (priorityCity != null) {
        return Failure(NotSupportedCityWithPriorityException(
          priorityCity,
          city.state,
        ));
      }

      return Failure(NotSupportedCityException(
        city.state.capitalCity, 
        city.state,
      ));
    }

    return const Success(unit);
  }

  AsyncResult<bool> updateResidentialAvailabilty(String name, String uf) async {
    final city = await _onboardingRepository.getCity(name: name, uf: uf);
    return city.fold(
      (cityOutput) {
        final residentialAvailability = _getPropertyType(cityOutput);

        final isResidentialAvailable =
            residentialAvailability != PropertyType.coworking;

        return Success(isResidentialAvailable);
      },
      (error) {
        return Failure(Exception('Falha ao obter cidade'));
      },
    );
  }

  PropertyType _getPropertyType(OpeningCity city) {
    if (city.addressType == null) {
      return PropertyType.coworking;
    }

    if (city.addressType == PropertyType.physicalAddress) {
      return PropertyType.physicalAddress;
    }

    if (city.addressType == PropertyType.both) {
      return PropertyType.both;
    }

    return PropertyType.coworking;
  }

  void updateEnterpriseOpeningAddress(EnterpriseAddress address) {
    _legalPerson = _legalPerson.copyWith(enterpriseOpeningAddress: address);
    if (_legalPerson.enterpriseOpeningAddress.addressType ==
        EnterprisePropertyType.virtualOffice) {
      setNullEnterpriseOpeningAddressVirtualFields();
    }

    notifyListeners();
  }

  void updateEnterpriseTradingName(String tradingName) {
    _legalPerson = _legalPerson.copyWith(enterpriseTradingName: tradingName);
    notifyListeners();
  }

  void setNullEnterpriseOpeningAddressVirtualFields() {
    _legalPerson = _legalPerson.copyWith(
      enterpriseOpeningAddress: _legalPerson.enterpriseOpeningAddress.copyWith(
        street: null,
        number: null,
        neighborhood: null,
        zipCode: null,
        complement: null,
      ),
    );
    notifyListeners();
  }

  void updateEnterpriseAddressType(EnterpriseAddressType addressType) {
    _legalPerson = _legalPerson.copyWith(enterpriseAddressType: addressType);
    notifyListeners();
  }

  void updateIptuFile(File iptuFile) {
    _legalPerson = _legalPerson.copyWith(
      iptuFile: iptuFile.fileToBase64,
    );
    notifyListeners();
  }

  void updateRentalContractFile(File rentalContractFile) {
    _legalPerson = _legalPerson.copyWith(
      rentalContractFile: rentalContractFile.fileToBase64,
    );

    notifyListeners();
  }

  AsyncResult<Unit> _saveCommand() async {
    unawaited(MixPanelEventAnalytics().trackEvent(Event.clicou_confirmar_dados_empresa.name));
    if (_legalPerson.enterpriseAddressType ==
        EnterpriseAddressType.virtualCaveo) {
      final virtualOfficeTerms = await _termsRepository.getLatestTermByKind(
        TermsKindEnum.virtualContract,
      );

      final virtualOfficeTerm = virtualOfficeTerms.getOrNull();

      if (virtualOfficeTerm != null) {
        await _termsRepository.acceptTerms([
          virtualOfficeTerm.id,
        ]);
      }
    }

    final response = await _onboardingRepository.saveOpeningStepAnswers(
      SaveAnswersRequest(
        currentStep: OpeningStep.companyDocumentsCollecting,
        enterpriseInformation: EnterpriseInformation(
          hasOtherPartners: _legalPerson.hasOtherPartners,
          iptuFile: _legalPerson.iptuFile,
          rentalContractFile: _legalPerson.rentalContractFile,
          tradingName: _legalPerson.enterpriseTradingName,
          address: Address(
            street: _legalPerson.enterpriseOpeningAddress.street,
            number: _legalPerson.enterpriseOpeningAddress.number,
            neighborhood: _legalPerson.enterpriseOpeningAddress.neighborhood,
            city: _legalPerson.enterpriseOpeningAddress.city,
            state: _legalPerson.enterpriseOpeningAddress.state,
            zipCode: _legalPerson.enterpriseOpeningAddress.zipCode,
            complement: _legalPerson.enterpriseOpeningAddress.complement,
            addressType: _legalPerson.enterpriseOpeningAddress.addressType,
          ),
          isVirtualOfficeOptant: _legalPerson.enterpriseAddressType ==
              EnterpriseAddressType.virtualCaveo,
        ),
      ),
    );

    if (response.isError()) {
      return Failure(Exception('Erro ao salvar informações da empresa'));
    }
    final data = response.getOrNull();

    if (data == null) {

      return Failure(Exception('Erro ao salvar informações da empresa'));
    }

    return const Success(unit);
  }

  void updateHasOtherPartners(bool hasOtherPartners) {
    _legalPerson = _legalPerson.copyWith(hasOtherPartners: hasOtherPartners);
    notifyListeners();
  }

  void updateEnterpriseLegalName(String legalName) {
    _legalPerson = _legalPerson.copyWith(enterpriseLegalName: legalName);
    notifyListeners();
  }

  void updateZipCode(String zipCode) {
    _legalPerson = _legalPerson.copyWith(
      enterpriseOpeningAddress:
          _legalPerson.enterpriseOpeningAddress.copyWith(zipCode: zipCode),
    );
    notifyListeners();
  }

  void updateHasAcceptedVirtualAddressCaveo(
      bool hasAcceptedVirtualAddressCaveo) {
    _legalPerson = _legalPerson.copyWith(
        hasAcceptedVirtualAddressCaveo: hasAcceptedVirtualAddressCaveo);
    notifyListeners();
  }

  String get enterpriseTradingName => _legalPerson.enterpriseTradingName;

  String get enterpriseLegalName => _legalPerson.enterpriseLegalName;

  String get enterpriseOpeningAddress =>
      '${_legalPerson.enterpriseOpeningAddress.city}, ${_legalPerson.enterpriseOpeningAddress.state}';

  EnterpriseAddressType get enterpriseAddressType =>
      _legalPerson.enterpriseAddressType;

  bool get hasOtherPartners => _legalPerson.hasOtherPartners;

  List<OpeningCity> _cities = [];

  void updateCities(List<OpeningCity> cities) {
    _cities = cities;
    notifyListeners();
  }

  List<OpeningCity> get cities => _cities;

  AsyncResult<Unit> _handleGetVirtualOfficeContract() async {
    final response =
        await virtualOfficeContractService.getVirtualOfficeContract();

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar informações do contrato'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar informações do contrato'));
    }

    return const Success(unit);
  }

  AsyncResult<AddressServiceResponse> _updateZipCode(String zipCode) async {
    final response =
        await addressService.getAddress(zipCode.replaceAll(RegExp(r'\D'), ''));

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar informações do endereço'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar informações do endereço'));
    }

    return Success(data);
  }
}
