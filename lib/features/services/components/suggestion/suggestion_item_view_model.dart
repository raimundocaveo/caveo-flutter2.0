import '../../service_desciption/models/suggestion.dart';
import 'suggestion_item_view.dart';

abstract class SuggestionItemViewModelDelegate {
  void didTapSuggestion(String suggestion);
  void didTapDeleteSuggestion(String id);
}

class SuggestionItemViewModel extends SuggestionItemViewModelProtocol {
  final Suggestion suggestion;
  final SuggestionItemViewModelDelegate suggestionItemViewModelDelegate;

  SuggestionItemViewModel({
    required this.suggestion,
    required this.suggestionItemViewModelDelegate,
  });

  @override
  String get title => suggestion.title;

  @override
  void didTapDeleteSuggestion() {
    suggestionItemViewModelDelegate.didTapDeleteSuggestion(suggestion.id.toString());
  }

  @override
  void didTapSuggestion() {
    suggestionItemViewModelDelegate.didTapSuggestion(suggestion.title);
  }
}
