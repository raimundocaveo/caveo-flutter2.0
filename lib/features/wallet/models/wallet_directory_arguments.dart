import '../components/document_item/document_item_view.dart';

class WalletDirectoryArguments {
  final String pageTitle;
  final List<DocumentItemViewModelProtocol> itemViewModels;

  WalletDirectoryArguments({required this.pageTitle, required this.itemViewModels});
}
