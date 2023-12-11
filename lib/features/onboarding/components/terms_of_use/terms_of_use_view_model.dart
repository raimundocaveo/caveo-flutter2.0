import 'package:flutter/foundation.dart';

import '../../../../shared/utils/launch_url.dart';
import '../../models/step_form.dart';
import '../../use_cases/sign_document_use_case.dart';
import 'terms_of_use_item/terms_of_use_item_view.dart';
import 'terms_of_use_item/terms_of_use_item_view_model.dart';
import 'terms_of_use_view.dart';

abstract class TermsOfUseViewModelDelegate {
  void didTapAcceptTermsOfUse(bool? value);
  void didTapPreviousTermsForm();
}

class TermsOfUseViewModel extends TermsOfUseViewModelProtocol {
  bool _termsSelected = false;
  bool _isDisabled = true;

  final StepForm stepForm;
  final TermsOfUseViewModelDelegate delegate;
  final SignDocumentUseCaseProtocol signDocumentUseCase;

  TermsOfUseViewModel({
    required this.stepForm,
    required this.delegate,
    required this.signDocumentUseCase,
  });

  @override
  bool get isDisabled => _isDisabled;

  @override
  String get title => stepForm.title;

  @override
  bool get checkboxValue => _termsSelected;

  @override
  void didTapAcceptTermsOfUse(bool? value) {
    _termsSelected = value ?? false;

    if (_termsSelected) {
      _setDisabled(false);
    } else {
      _setDisabled(true);
    }
  }

  @override
  List<TermsOfUseItemViewModelProtocol> get termsItemViewModels {
    var count = 0;
    final termsList = <TermsOfUseItemViewModel>[];

    final expression = RegExp(r'<b>(.*?)</b>');
    final matches = expression.allMatches(stepForm.description);
    final splitted = stepForm.description.replaceAll(expression, '').split('/n');

    for (final match in matches) {
      termsList.add(TermsOfUseItemViewModel(title: match.group(1) ?? '', subtitle: splitted[count]));
      count++;
    }

    return termsList;
  }

  @override
  void didTapPreviousFormStep() {
    delegate.didTapPreviousTermsForm();
  }

  @override
  void didTapConditions() {
    if (kDebugMode) {
      LaunchUrl.launchInBrowser('https://staging.caveo.jera.com.br${stepForm.link}');
    } else {
      LaunchUrl.launchInBrowser('https://admin.caveo.com.br${stepForm.link}');
    }
  }

  void _signDocument() {
    signDocumentUseCase.execute(
      type: stepForm.kind.toUpperCase(),
      hasUse: true,
      success: () {},
      failure: (error) {},
    );
  }

  void _setDisabled(bool value) {
    _isDisabled = value;
    notifyListeners();
  }

  @override
  void didTapNextStep() {
    _signDocument();

    delegate.didTapAcceptTermsOfUse(true);
  }
}
