import 'package:flutter/material.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../../shared/localization/localization_service.dart';
import '../../../../../support/extensions/string_formatter.dart';
import '../../services/onboarding_service.dart';
import '../models/get_opening_cities_response.dart';
import '../models/get_opening_step_answers_response.dart';
import '../models/get_opening_steps_response.dart';
import '../models/save_answers_request.dart';
import 'onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingService _onboardingService;
  final LocalizationService _localizationService;

  OnboardingRepositoryImpl({
    required OnboardingService onboardingService,
    required LocalizationService localizationService,
  })  : _onboardingService = onboardingService,
        _localizationService = localizationService;

  @override
  AsyncResult<GetOpeningStepsResponse> getCurrentOpeningStep() async {
    final response = await _onboardingService.getCurrentOpeningStep();

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar etapa'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar etapa'));
    }

    return Success(data);
  }

  @override
  AsyncResult<GetOpeningStepAnswersResponse> getOpeningStepAnswers() async {
    final response = await _onboardingService.getOpeningStepAnswers();

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    return Success(data);
  }

  @override
  AsyncResult<GetOpeningCitiesResponse> getOpeningCities({
    String? uf,
    String? name,
  }) async {
    final response = await _onboardingService.getOpeningCities(
      name: name,
      uf: uf,
    );

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar cidades'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar cidades'));
    }

    return Success(data);
  }

  @override
  AsyncResult<List<LocalizationServiceCitiesOutput>> getSupportedCities({
    String? name,
  }) async {
    if (name == null || name.isEmpty) {
      return Failure(Exception('Nome da cidade não pode ser vazio'));
    }

    final response = await _localizationService.getCities(
      name: name,
    );
    if (response.isError()) {
      return Failure(Exception('Erro ao buscar cidades'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar cidades'));
    }

    return Success(data);
  }

  @override
  AsyncResult<OpeningCity> getCity(
      {required String name, required String uf}) async {
    final response = await _localizationService.getCity(name: name, uf: uf);
    if (response.isError()) {
      return Failure(Exception('Erro ao buscar cidade'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar cidade'));
    }

    return Success(data);
  }

  @override
  AsyncResult<Unit> saveOpeningStepAnswers(SaveAnswersRequest input) async {
    final response = await _onboardingService.saveOpeningStepAnswers(input);

    if (response.isError()) {
      return Failure(Exception('Erro ao salvar informações da empresa'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao salvar informações da empresa'));
    }

    return Success(data);
  }
}
