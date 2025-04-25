import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../data/models/get_opening_cities_response.dart';
import '../../../../data/repositories/onboarding_repository.dart';
import '../data/models/edit_opening_address_model.dart';

class EditOpeningAddressViewModel extends ChangeNotifier {
  late final loadCommand = Command0(_loadCommand);
  late final saveCommand = Command0(_saveCommand);

  final OnboardingRepository _onboardingRepository;

  EditOpeningAddressModel editOpeningAddressModel;

  EditOpeningAddressViewModel({
    required this.editOpeningAddressModel,
    required OnboardingRepository onboardingRepository,
  }) : _onboardingRepository = onboardingRepository;

  void onCityTap(OpeningCity city) {
    editOpeningAddressModel = editOpeningAddressModel.copyWith(
      openingAddressState: city.name,
    );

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

    editOpeningAddressModel = editOpeningAddressModel.copyWith(
      openingCities: data.cities,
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
