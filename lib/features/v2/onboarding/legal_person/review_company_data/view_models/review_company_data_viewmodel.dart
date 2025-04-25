import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../../../support/utils/mobile_router.dart';
import '../../../data/repositories/onboarding_repository.dart';
import '../data/models/review_company_model.dart';
import '../edit_opening_address/ui/edit_opening_address_screen.dart';

class ReviewCompanyDataViewModel extends ChangeNotifier {
  late final loadCommand = Command0(_loadCommand);
  late final onConfirmCommand = Command0(_onConfirmCommand);
  late final onEditOpeningAddressCommand =
      Command0(_onEditOpeningAddressCommand);

  final OnboardingRepository _onboardingRepository;

  ReviewCompanyModel reviewCompanyModel;

  ReviewCompanyDataViewModel({
    required this.reviewCompanyModel,
    required OnboardingRepository onboardingRepository,
  }) : _onboardingRepository = onboardingRepository;

  AsyncResult<Unit> _loadCommand() async {
    final response = await _onboardingRepository.getOpeningStepAnswers();

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    reviewCompanyModel = reviewCompanyModel.copyWith(
      enterpriseLegalName: data.personalInformation.name,
      enterpriseAddressType: EnterpriseAddressType.virtualCaveo,
      hasOtherPartners: false,
      openingAddressState: data.enterpriseInformation.openingAddressState,
    );

    notifyListeners();

    return const Success(unit);
  }

  void onTermsConfirmedChanged(bool value) {
    reviewCompanyModel = reviewCompanyModel.copyWith(
      hasConfirmedTerms: value,
    );

    notifyListeners();
  }

  AsyncResult<Unit> _onEditOpeningAddressCommand() async {
    final navigation = MobileRouter.navigatorKey.currentState;

    await navigation?.pushNamed(
      '/onboarding/legal_person/review_company_data/edit_opening_address',
    );

    return const Success(unit);
  }

  AsyncResult<Unit> _onConfirmCommand() async {
    await Future.delayed(const Duration(seconds: 3));

    return const Success(unit);
  }
}
