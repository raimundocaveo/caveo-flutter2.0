import 'package:flutter/material.dart';
import 'package:scroll_to_index/scroll_to_index.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../shared/models/myself_model.dart';
import '../../../support/extensions/general_extensions.dart';
import '../../../support/remote_config/remote_config_provider.dart';
import '../../../support/remote_config/remote_config_values.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/launch_url_provider.dart';
import '../../profile/uses_cases/profile_use_case.dart';
import '../use_cases/get_step_use_case.dart';
import '../use_cases/get_whats_app_url_use_case.dart';
import '../use_cases/send_agreement_use_case.dart';
import 'models/step_registration.dart';
import 'registration_steps_view_controller.dart';

class RegistrationStepsViewModel extends RegistrationStepsProtocol {
  bool _isLoading = true;
  bool _hasFinished = true;
  bool _isFromSelectedCities = true;

  late Myself _profile;

  List<StepRegistration> _steps = [];

  PageController? _pageScrollController;
  late AnimationController _lottieController;
  final _indicatorScrollController = AutoScrollController(axis: Axis.horizontal);

  RegistrationStepsViewModel({
    required this.remoteConfig,
    required this.getStepUseCase,
    required this.launchUrlProvider,
    required this.profileAccountUseCase,
    required this.sendAgreementUserCase,
    required this.getWhatsAppUrlUseCase,
  });

  final GetStepUseCaseProtocol getStepUseCase;
  final RemoteConfigProviderProtocol remoteConfig;
  final LaunchUrlProviderProtocol launchUrlProvider;
  final ProfileUseCaseProtocol profileAccountUseCase;
  final SendAgreementUseCaseProtocol sendAgreementUserCase;
  final GetWhatsAppUrlUseCaseProtocol getWhatsAppUrlUseCase;

  @override
  bool get isEmpty => _steps.isEmpty;

  @override
  bool get isLoading => _isLoading;

  @override
  bool get hasFinished => _hasFinished;

  @override
  bool get hasNotViewedInformative => _profile.viewedInformativeDate?.isNull() ?? true;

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
  String get stepFourCustomButtonLabel {
    return remoteConfig.getString(RemoteConfigValues.registerStepFourButtonLabel.valueKey);
  }

  @override
  void didTapStepFourCustomButton() {
    final link = remoteConfig.getString(RemoteConfigValues.registerStepFourButtonLink.valueKey);
    goToExternalLink?.call(link);
  }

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
    if (_isFromSelectedCities) {
      goToHome?.call();
      return;
    }

    showAgreementDialog?.call();
  }

  @override
  void didTapSupport() {
    _getWhatsAppUrl();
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
        _isFromSelectedCities = profile.isFromSaoPaulo ?? false;
        _getStepRegistration();
      },
      failure: (error) async {
        await Sentry.captureException(error);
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
        final pageStep = result.currentStep.toInt() - 1;

        if (_steps.currentStepIndex != _steps.lastStepIndex && !isEmpty) {
          _hasFinished = false;

          _steps.removeLast();
        }

        _pageScrollController = PageController(initialPage: pageStep);

        _changeLoadingStatus(false);
        _setStartIndicator();

        _showAgreementDialogByCity();
      },
      failure: (error) async {
        await Sentry.captureException(error);
        onFailureRequest?.call(error.description);
        _changeLoadingStatus(false);
      },
    );
  }

  void _showAgreementDialogByCity() {
    if (hasNotViewedInformative == false) return;

    const stepFour = 4;
    final currentStep = steps.currentStepIndex ?? steps.lastStepIndex;

    if (_isFromSelectedCities && currentStep >= stepFour) {
      showSelectedCitiesAgreementDialog?.call();
    }
  }

  void _setStartIndicator() {
    _indicatorScrollController.scrollToIndex(
      steps.currentStepIndex ?? steps.lastStepIndex,
      preferPosition: AutoScrollPosition.middle,
    );
  }

  void _sendUserAgreement() {
    _changeLoadingStatus(true);
    sendAgreementUserCase.execute(
      date: DateTime.now().toString(),
      success: () {
        if (_isFromSelectedCities == false) goToHome?.call();

        _changeLoadingStatus(false);
      },
      failure: (error) async {
        await Sentry.captureException(error);
        onFailureRequest?.call(error.description);
        _changeLoadingStatus(false);
      },
    );
  }

  void _getWhatsAppUrl() {
    _changeLoadingStatus(true);
    getWhatsAppUrlUseCase.execute(
      success: (url) {
        _openUrl(url);
        _changeLoadingStatus(false);
      },
      failure: (error) async {
                await Sentry.captureException(error);
        onFailureRequest?.call(error.description);
        _changeLoadingStatus(false);
      },
    );
  }

  void _openUrl(String url) {
    EventTrigger.triggerEvent(event: Event.visualizouAjuda);

    launchUrlProvider.redirectToExternalSite(
      urlPath: url,
      failure: onFailureLaunchUrl,
    );
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
