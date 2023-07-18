import '../../../../support/enums/document_subtype.dart';
import '../../../../support/utils/constants.dart';
import '../../models/wallet_document.dart';
import 'document_item_view.dart';

abstract class DocumentItemViewModelDelegate {
  void didTapShareDocument({required String link});
  void didTapDocument({required WalletDocument document});
  void didTapDeleteDocument({required WalletDocument document});
}

class DocumentItemViewModel extends DocumentItemViewModelProtocol {
  final WalletDocument document;
  final DocumentItemViewModelDelegate documentItemViewModelDelegate;

  DocumentItemViewModel({
    required this.document,
    required this.documentItemViewModelDelegate,
  });

  @override
  String get title => '${document.title}.$_fileExtension';

  @override
  bool get hasPopupMenuButton => document.subtype != DocumentSubtype.statements;

  @override
  String get iconPath {
    if (_fileExtension == Constants.pdfExtension) {
      return Constants.icPdfThumbPath;
    } else {
      return Constants.icImageThumbPath;
    }
  }

  @override
  void didTapItem() {
    documentItemViewModelDelegate.didTapDocument(document: document);
  }

  @override
  void didTapActions() {
    // TODO: implementar na próxima sprint
  }

  @override
  void onSelectedPopupMenu(int value) {
    if (value == Constants.firstItem) {
      documentItemViewModelDelegate.didTapShareDocument(link: document.link);
    } else {
      documentItemViewModelDelegate.didTapDeleteDocument(document: document);
    }
  }

  String get _fileExtension {
    return document.link.split('.').last.split('?').first;
  }
}
