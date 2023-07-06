import 'package:flutter/src/widgets/editable_text.dart';

import '../../../shared/models/servico_model.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../../support/utils/constants.dart';
import '../components/suggestion/suggestion_item_view.dart';
import '../components/suggestion/suggestion_item_view_model.dart';
import '../use_cases/create_suggetion_description_use_case.dart';
import '../use_cases/delete_suggetions_description_use_case.dart';
import '../use_cases/get_suggestions_description_use_case.dart';
import 'models/suggestion.dart';
import 'service_description_view_controller.dart';

class ServiceDescriptionViewModel extends ServiceDescriptionProtocol implements SuggestionItemViewModelDelegate {
  bool _isLoading = false;
  bool _isButtonDisabled = true;
  final _suggetionsList = List<Suggestion>.empty(growable: true);

  final Servico service;
  final TextEditingController textEditingController;
  final GetSuggestionsDescriptionUseCaseProtocol getSuggetionsDescriptionUseCase;
  final CreateSuggestionDescriptionUseCaseProtocol createSuggestionDescriptionUseCase;
  final DeleteSuggestionDescriptionUseCaseProtocol deleteSuggestionsDescriptionUseCase;

  ServiceDescriptionViewModel({
    required this.service,
    required this.textEditingController,
    required this.getSuggetionsDescriptionUseCase,
    required this.createSuggestionDescriptionUseCase,
    required this.deleteSuggestionsDescriptionUseCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  String get clientName => service.cliente?.name ?? '';

  @override
  String get serviceDate => service.dataFormatada;

  @override
  bool get isButtonDisabled => _isButtonDisabled;

  @override
  String get serviceType => service.tipo?.description ?? '';

  @override
  bool get hasSuggestionChip => suggestionViewModels.isEmpty || _hasShowKeyboard;

  @override
  TextEditingController get descriptionController => textEditingController;

  @override
  List<SuggestionItemViewModelProtocol> get suggestionViewModels {
    return _suggetionsList.map((suggestion) {
      return SuggestionItemViewModel(
        suggestion: suggestion,
        suggestionItemViewModelDelegate: this,
      );
    }).toList();
  }

  @override
  void getSuggestionsDescription() {
    _setLoading(true);
    getSuggetionsDescriptionUseCase.execute(
      success: (suggestions) {
        _suggetionsList.clear();
        _suggetionsList.addAll(suggestions);
        _suggetionsList.sort((a, b) => a.title.length.compareTo(b.title.length));
      },
      onComplete: () => _setLoading(false),
    );
  }

  @override
  void didTapDeleteSuggestion(String id) {
    _suggetionsList.removeWhere((suggestion) => suggestion.id.toString() == id);
    notifyListeners();
    deleteSuggestionsDescriptionUseCase.execute(id: id);
  }

  @override
  void didTapSuggestion(String suggestion) {
    descriptionController.text = suggestion;
    updateDescription(suggestion);
  }

  @override
  void didTapNextStep() {
    _checkIfExistsSuggestion();
    service.descricao = descriptionController.text;

    final description = service.tipo?.description?.toLowerCase().accentRemoval();
    final healthInsuranceType = Constants.healthInsuranceService.toLowerCase().accentRemoval();
    final particularServiceType = Constants.particularService.toLowerCase().accentRemoval();

    if (description == healthInsuranceType || description == particularServiceType) {
      goToPatient?.call(service);
    } else {
      goToObservation?.call(service);
    }
  }

  @override
  void updateDescription(String? description) {
    _isButtonDisabled = description?.isEmpty ?? false;
    notifyListeners();
  }

  void _checkIfExistsSuggestion() {
    final hasSuggestion = _suggetionsList.any((suggestion) {
      return suggestion.title.accentRemoval() == descriptionController.text.accentRemoval();
    });

    if (hasSuggestion) return;
    _createSuggestion();
  }

  void _createSuggestion() {
    createSuggestionDescriptionUseCase.execute(
      suggestion: descriptionController.text,
      success: (suggestion) {
        _suggetionsList.add(suggestion);
        notifyListeners();
      },
    );
  }

  void _setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  bool get _hasShowKeyboard => verifyKeyboard?.call() ?? false;

  @override
  bool get hasNotSuggestionChip => !hasSuggestionChip;
}
