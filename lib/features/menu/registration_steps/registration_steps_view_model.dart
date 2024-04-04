import 'package:flutter/material.dart';
import 'package:scroll_to_index/scroll_to_index.dart';

import '../../../shared/models/myself_model.dart';
import '../../profile/uses_cases/profile_use_case.dart';
import '../use_cases/get_step_use_case.dart';
import '../use_cases/send_agreement_use_case.dart';
import 'models/step_registration.dart';
import 'registration_steps_view_controller.dart';

class RegistrationStepsViewModel extends RegistrationStepsProtocol {
  int _stepNumber = 0;

  bool _isLoading = true;
  bool _hasFinished = true;

  late Myself _profile;

  List<StepRegistration> _steps = [];

  PageController? _pageScrollController;
  late AnimationController _lottieController;
  final _indicatorScrollController = AutoScrollController(axis: Axis.horizontal);

  RegistrationStepsViewModel({
    required this.getStepUseCase,
    required this.profileAccountUseCase,
    required this.sendAgreementUserCase,
  });

  final GetStepUseCaseProtocol getStepUseCase;
  final ProfileUseCaseProtocol profileAccountUseCase;
  final SendAgreementUseCaseProtocol sendAgreementUserCase;

  @override
  int get stepNumber => _stepNumber;

  @override
  bool get isEmpty => _steps.isEmpty;

  @override
  bool get isLoading => _isLoading;

  @override
  bool get hasFinished => _hasFinished;

  @override
  List<StepRegistration> get steps => _steps;

  @override
  PageController? get pageScrollController => _pageScrollController;

  @override
  AnimationController get lottieController => _lottieController;

  @override
  AutoScrollController get indicatorScrollController => _indicatorScrollController;

  @override
  set lottieController(AnimationController controller) => _lottieController = controller;

  @override
  void showConfettiAnimation() {
    lottieController.reset();
    lottieController.forward();
  }

  @override
  void loadContent() {
    _getProfile();
  }

  @override
  void verifyScheduling() {
    final hasScheduling = _profile.hasScheduling ?? false;
    final isCompanyOpeningProfile = _profile.businessProfile == BusinessProfile.companyOpening;
    final isDocumentsCollected = _profile.documentsCollected ?? false;

    if (isCompanyOpeningProfile && isDocumentsCollected && !hasScheduling) {
      goToScheduling?.call();
    } else {
      showHasScheduleDialog?.call();
    }
  }

  @override
  void didTapMyWallet() {
    var enterpriseId = '';
    if (_profile.enterprises?.isNotEmpty ?? false) {
      enterpriseId = _profile.enterprises?.first.id ?? '';
    }
    goToMyWallet?.call(enterpriseId);
  }

  @override
  void didTapConclude() {
    showAgreementDialog?.call();
  }

  @override
  void didTapSupport() {
    goToWhatsAppSupport?.call();
  }

  @override
  void didTapAgreeWarning() {
    _sendUserAgreement();
  }

  void _getProfile() {
    _changeLoadingStatus(true);
    profileAccountUseCase.execute(
      success: (profile) {
        _profile = profile;
        _getStepRegistration();
      },
      failure: (error) {
        onFailureRequest?.call(error.description);
        _changeLoadingStatus(false);
      },
    );
  }

  void _getStepRegistration() {
    _changeLoadingStatus(true);
    getStepUseCase.execute(
      success: (result) {
        _steps = result.steps ?? [];
        _stepNumber = result.currentStep;

        if (_steps.currentStepIndex != _steps.lastStepIndex && !isEmpty) {
          _hasFinished = false;
          _steps.removeLast();
        }

        _pageScrollController = PageController(initialPage: _steps.currentStepIndex ?? 0);

        _changeLoadingStatus(false);
        _setStartIndicator();
      },
      failure: (error) {
        onFailureRequest?.call(error.description);
        _changeLoadingStatus(false);
      },
    );
  }

  void _setStartIndicator() {
    _indicatorScrollController.scrollToIndex(
      steps.currentStepIndex ?? steps.lastStepIndex,
      preferPosition: AutoScrollPosition.middle,
    );
  }

  void _sendUserAgreement() {
    _changeLoadingStatus(true);
    Future.delayed(const Duration(seconds: 2), () {
      goToHome?.call();
      // TODO: Ativar quando tiver API
      // sendAgreementUserCase.execute(
      //   success: () {
      //     goToHome?.call();
      //     _changeLoadingStatus(false);
      //   },
      //   failure: (error) {
      //     onFailureRequest?.call(error.description);
      //     _changeLoadingStatus(false);
      //   },
      // );
    });
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
