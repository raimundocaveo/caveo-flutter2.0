import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../../../support/utils/mobile_router.dart';
import '../../../data/repositories/onboarding_repository.dart';
import '../../domain/models/legal_person.dart';

class ReviewCompanyDataViewModel extends ChangeNotifier {
  late final loadCommand = Command0(_loadCommand);
  late final onConfirmCommand = Command0(_onConfirmCommand);
  late final onEditOpeningAddressCommand =
      Command0(_onEditOpeningAddressCommand);

  final OnboardingRepository _onboardingRepository;
  final LegalPerson _legalPerson;

  LegalPerson get legalPerson => _legalPerson;

  ReviewCompanyDataViewModel({
    required OnboardingRepository onboardingRepository,
    required LegalPerson legalPerson,
  })  : _onboardingRepository = onboardingRepository,
        _legalPerson = legalPerson;

  AsyncResult<Unit> _loadCommand() async {
    final response = await _onboardingRepository.getOpeningStepAnswers();

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar informações da empresa'));
    }

    _legalPerson.enterpriseTradingName = data.personalInformation.name;
    _legalPerson.enterpriseAddressType = EnterpriseAddressType.virtualCaveo;
    _legalPerson.hasOtherPartners = false;

    _legalPerson.enterpriseOpeningAddress = EnterpriseAddress(
      street: data.enterpriseInformation.enterpriseAddress.street,
      number: data.enterpriseInformation.enterpriseAddress.number,
      neighborhood: data.enterpriseInformation.enterpriseAddress.neighborhood,
      city: data.enterpriseInformation.enterpriseAddress.city,
      state: data.enterpriseInformation.enterpriseAddress.state,
      zipCode: data.enterpriseInformation.enterpriseAddress.zipCode,
    );

    notifyListeners();

    return const Success(unit);
  }

  void onTermsConfirmedChanged(bool value) {
    notifyListeners();
  }

  AsyncResult<Unit> _onEditOpeningAddressCommand() async {
    final navigation = MobileRouter.navigatorKey.currentState;

    await navigation?.pushNamed(
      '/onboarding/legal_person/review_company_data/edit_opening_address',
    );

    notifyListeners();

    return const Success(unit);
  }

  AsyncResult<Unit> _onConfirmCommand() async {
    await Future.delayed(const Duration(seconds: 3));

    return const Success(unit);
  }
}
