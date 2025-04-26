import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../data/models/get_opening_cities_response.dart';
import '../../../../data/repositories/onboarding_repository.dart';
import '../../domain/models/company_registration_model.dart';
import '../../domain/models/company_registration_notifier.dart';

class EditOpeningAddressViewModel extends ChangeNotifier {
  late final loadCommand = Command0(_loadCommand);
  late final saveCommand = Command0(_saveCommand);

  final OnboardingRepository _onboardingRepository;
  final CompanyRegistrationNotifier _companyRegistrationNotifier;

  EditOpeningAddressViewModel({
    required OnboardingRepository onboardingRepository,
    required CompanyRegistrationNotifier companyRegistrationNotifier,
  })  : _onboardingRepository = onboardingRepository,
        _companyRegistrationNotifier = companyRegistrationNotifier;

  void onCityTap(OpeningCity city) {
    _companyRegistrationNotifier.updateOpeningAddressState(city.name);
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

    _companyRegistrationNotifier.updateOpeningCities(data.cities);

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
