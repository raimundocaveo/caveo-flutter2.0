import 'package:flutter/material.dart';
import 'package:result_dart/result_dart.dart';

import '../../services/onboarding_service.dart';
import '../models/get_opening_cities_response.dart';
import '../models/get_opening_step_answers_response.dart';
import '../models/get_opening_steps_response.dart';
import 'onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingService _onboardingService;

  OnboardingRepositoryImpl({
    required OnboardingService onboardingService,
  }) : _onboardingService = onboardingService;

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
  AsyncResult<GetOpeningCitiesResponse> getOpeningCities() async {
    final response = await _onboardingService.getOpeningCities();

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar cidades'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar cidades'));
    }

    return Success(data);
  }
}
