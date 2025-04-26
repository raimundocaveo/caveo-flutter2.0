import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../data/models/get_opening_cities_response.dart';
import '../../../../data/repositories/onboarding_repository.dart';
import '../../../domain/models/legal_person.dart';
import '../domain/models/edit_opening_address.dart';

class EditOpeningAddressViewModel extends ChangeNotifier {
  late final loadCommand = Command0(_loadCommand);
  late final saveCommand = Command0(_saveCommand);

  final OnboardingRepository _onboardingRepository;

  final LegalPerson _legalPerson;
  EditOpeningAddress _editOpeningAddress;

  EditOpeningAddressViewModel({
    required OnboardingRepository onboardingRepository,
    required LegalPerson legalPerson,
    required EditOpeningAddress editOpeningAddress,
  })  : _onboardingRepository = onboardingRepository,
        _legalPerson = legalPerson,
        _editOpeningAddress = editOpeningAddress;

  LegalPerson get legalPerson => _legalPerson;

  List<OpeningCity> get cities => _editOpeningAddress.cities;

  void onCityTap(OpeningCity city) {
    _legalPerson.enterpriseOpeningAddress.city = city.name;
    _legalPerson.enterpriseOpeningAddress.state = city.state.name;
    _legalPerson.enterpriseOpeningAddress.street = '';
    _legalPerson.enterpriseOpeningAddress.number = '';
    _legalPerson.enterpriseOpeningAddress.neighborhood = '';
    _legalPerson.enterpriseOpeningAddress.zipCode = '';

    notifyListeners();
  }

  AsyncResult<Unit> _loadCommand() async {
    final response = await _onboardingRepository.getOpeningCities();

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    _editOpeningAddress = _editOpeningAddress.copyWith(
      cities: data.cities,
    );

    return const Success(unit);
  }

  AsyncResult<Unit> _saveCommand() async {
    // if (editOpeningAddressModel.openingAddressState.isEmpty) {
    //   return Failure(Exception('Cidade não selecionada'));
    // }

    // final city = editOpeningAddressModel.openingCities.firstWhere(
    //   (city) => city.name == editOpeningAddressModel.openingAddressState,
    // );

    // if (!city.state.isSupported) {
    //   return Failure(NotSupportedStateException(city.state.name));
    // }

    // if (!city.isSupported) {
    //   return Failure(NotSupportedCityException(city.name, city.state.name));
    // }

    // final response = await _onboardingRepository.saveOpeningAddress(
    //   editOpeningAddressModel.openingAddressState,
    // );

    // if (response.isError()) {
    //   return Failure(Exception('Erro ao salvar endereço de abertura'));
    // }

    return const Success(unit);
  }
}
