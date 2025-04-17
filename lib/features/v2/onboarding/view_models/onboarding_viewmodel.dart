import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../data/repositories/onboarding_repository.dart';

class OnboardingViewModel {
  final OnboardingRepository _onboardingRepository;

  late final loadCommand = Command0(_handleLoad);
  late final sendDocumentsCommand = Command0(_handleSendDocuments);

  OnboardingViewModel(this._onboardingRepository);

  AsyncResult<Unit> _handleLoad() async {
    try {
      final response = await _onboardingRepository.getCurrentOpeningStep();

      debugPrint('current step: ${response.step}');
      debugPrint('current question: ${response.currentQuestion}');

      return const Success(unit);
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  AsyncResult<Unit> _handleSendDocuments() async {
    try {
      // wait 3 seconds
      await Future.delayed(const Duration(seconds: 3));

      return const Success(unit);
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    }
  }
}
