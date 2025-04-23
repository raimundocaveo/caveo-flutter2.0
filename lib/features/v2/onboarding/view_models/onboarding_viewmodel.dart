import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../data/models/onboarding_model.dart';
import '../data/repositories/onboarding_repository.dart';

class OnboardingViewModel extends ChangeNotifier {
  final OnboardingRepository onboardingRepository;

  OnboardingModel onboardingModel;

  late final loadCommand = Command0(_handleLoad);
  late final sendDocumentsCommand = Command0(_handleSendDocuments);

  OnboardingViewModel({
    required this.onboardingRepository,
    required this.onboardingModel,
  });

  AsyncResult<Unit> _handleLoad() async {
    try {
      final response = await onboardingRepository.getCurrentOpeningStep();

      final currentStep = response.getOrThrow().step;

      onboardingModel = onboardingModel.copyWith(
        currentStep: currentStep,
      );

      notifyListeners();

      return const Success(unit);
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  AsyncResult<Unit> _handleSendDocuments() async {
    try {
      return const Success(unit);
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    }
  }
}
