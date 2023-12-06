import 'terms_of_use_item_view.dart';

class TermsOfUseItemViewModel extends TermsOfUseItemViewModelProtocol {
  TermsOfUseItemViewModel({
    required this.title,
    required this.subtitle,
  });

  @override
  final String title;

  @override
  final String subtitle;
}
