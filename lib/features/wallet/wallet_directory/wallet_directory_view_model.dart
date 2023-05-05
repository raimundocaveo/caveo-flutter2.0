import '../components/document_item/document_item_view.dart';
import '../models/wallet_directory_arguments.dart';
import 'wallet_directory_view_controller.dart';

class WalletDirectoryViewModel extends WalletDirectoryProtocol {
  final WalletDirectoryArguments arguments;

  WalletDirectoryViewModel({required this.arguments});

  @override
  String get pageTitle => arguments.pageTitle;

  @override
  List<DocumentItemViewModelProtocol> get documentsViewModels => arguments.itemViewModels;
}
