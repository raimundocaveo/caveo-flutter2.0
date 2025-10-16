import 'package:flutter/foundation.dart';

import '../../../../.env.dart' as env;
import '../../../../shared/utils/launch_url.dart';
import '../../models/step_form.dart';
import '../../use_cases/sign_document_use_case.dart';
import 'terms_of_use_item/terms_of_use_item_view.dart';
import 'terms_of_use_item/terms_of_use_item_view_model.dart';
import 'terms_of_use_view.dart';

abstract class TermsOfUseViewModelDelegate {
  void didTapAcceptTermsOfUse();
  void didTapPreviousTermsForm();
}

class TermsOfUseViewModel extends TermsOfUseViewModelProtocol {
  bool _termsSelected = false;
  bool _isDisabled = true;
  bool _isLoading = false;

  final bool signTerm;
  final StepForm stepForm;
  final void Function(String error) onFailure;
  final TermsOfUseViewModelDelegate delegate;
  final SignDocumentUseCaseProtocol signDocumentUseCase;

  TermsOfUseViewModel({
    required this.signTerm,
    required this.stepForm,
    required this.delegate,
    required this.onFailure,
    required this.signDocumentUseCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isDisabled => _isDisabled && !signTerm;

  @override
  String get title => stepForm.title;

  @override
  bool get checkboxValue => _termsSelected || signTerm;

  @override
  List<TermsOfUseItemViewModelProtocol> get termsItemViewModels {
    var count = 0;
    final termsList = <TermsOfUseItemViewModel>[];

    final expression = RegExp(r'<b>(.*?)</b>');
    final matches = expression.allMatches(stepForm.description);
    final splitted =
        stepForm.description.replaceAll(expression, '').split('/n');

    for (final match in matches) {
      termsList.add(TermsOfUseItemViewModel(
        title: match.group(1) ?? '',
        subtitle: splitted[count],
      ));
      count++;
    }

    return termsList;
  }

  @override
  void didTapAcceptTermsOfUse(bool? value) {
    _termsSelected = value ?? false;

    _setDisabled(!_termsSelected);
  }

  @override
  void didTapPreviousFormStep() {
    if (!signTerm) {
      delegate.didTapPreviousTermsForm();
      return;
    }

    _signDocument(hasUse: true, onTap: delegate.didTapPreviousTermsForm);
  }

  @override
  void didTapNextStep() {
    _signDocument(
        hasUse: false, onTap: () => delegate.didTapAcceptTermsOfUse());
  }

  @override
  void didTapConditions() {
    final conditionsUrl = kDebugMode
        ? '${env.BASE_API_URL_STAGING}${stepForm.link}'
        : '${env.BASE_API_URL_PRODUCTION}${stepForm.link}';

    LaunchUrl.launchInBrowser(conditionsUrl);
  }

  void _signDocument({required bool hasUse, required VoidCallback? onTap}) {
    _setLoading(true);
    signDocumentUseCase.execute(
      type: stepForm.kind.toUpperCase(),
      hasUse: hasUse,
      success: () {
        _setLoading(false);
        onTap?.call();
      },
      failure: (error) {
        onFailure.call(error.description);
        _setLoading(false);
      },
    );
  }

  void _setDisabled(bool value) {
    _isDisabled = value;
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
