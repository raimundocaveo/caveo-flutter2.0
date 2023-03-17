import '../../../support/utils/download_file.dart';
import '../components/document_item/document_item_view.dart';
import '../components/document_item/documents_item_view_model.dart';
import '../models/wallet_data.dart';
import '../models/wallet_document.dart';
import '../use_cases/get_documents_use_case.dart';
import '../use_cases/get_link_temporary_use_case.dart';
import 'wallet_view_controller.dart';

class WalletViewModel extends WalletProtocol implements DocumentItemViewModelDelegate {
  // Private Properties
  WalletData? _documents;
  bool _isLoading = false;
  late WalletDocument _currentDocument;

  // Public Properties
  final String enterpriseId;
  final RemoteFileProtocol remoteFile;
  final GetDocumentsUseCaseProtocol getDocumentUseCase;
  final GetLinkTemporaryUseCaseProtocol getTemporaryLinkUseCase;

  // Init
  WalletViewModel({
    required this.remoteFile,
    required this.enterpriseId,
    required this.getDocumentUseCase,
    required this.getTemporaryLinkUseCase,
  });

  // Getters
  @override
  bool get isLoading => _isLoading;

  @override
  List<DocumentItemViewModelProtocol> get companyDocumentsViewModels {
    final viewModels = _documents?.companyDocuments.map((document) {
      return DocumentItemViewModel(
        document: document,
        documentItemViewModelDelegate: this,
      );
    }).toList();

    return viewModels ?? [];
  }

  @override
  List<DocumentItemViewModelProtocol> get personalDocumentsViewModels {
    final viewModels = _documents?.personalDocuments.map((document) {
      return DocumentItemViewModel(
        document: document,
        documentItemViewModelDelegate: this,
      );
    }).toList();

    return viewModels ?? [];
  }

  // Public Functions
  @override
  void getDocuments() {
    _changeLoadingStatus(true);
    getDocumentUseCase.execute(
      enterpriseId: enterpriseId,
      success: (documents) {
        _documents = documents;
        _changeLoadingStatus(false);
      },
      failure: (error) {
        onFailureGetDocuments?.call(error.description);
        _changeLoadingStatus(false);
      },
    );
  }

  @override
  void didTapAddDocument() {
    // TODO: implement didTapAddDocument
  }

  @override
  void didTapDocument({required WalletDocument document}) {
    showLoadingFile?.call();
    _currentDocument = document;
    _downloadFile();
  }

  // Private Functions
  void _getTemporaryLink() {
    getTemporaryLinkUseCase.execute(
      id: _currentDocument.id,
      success: (link) {
        _updateDocumentLink(link);
        _downloadFile();
      },
      failure: (error) => onFailureGetTemporaryLink?.call(error.description),
    );
  }

  void _updateDocumentLink(String newLink) {
    if (_currentDocument.type == DocumentType.personal) {
      final index = _documents?.personalDocuments.indexOf(_currentDocument) ?? 0;

      _documents?.personalDocuments.elementAt(index).link = newLink;
    }

    if (_currentDocument.type == DocumentType.company) {
      final index = _documents?.companyDocuments.indexOf(_currentDocument) ?? 0;

      _documents?.companyDocuments.elementAt(index).link = newLink;
    }
  }

  void _downloadFile() {
    remoteFile.download(
      url: _currentDocument.link,
      success: (file) {
        _openFile(file: file);
        dismissLoadingFile?.call();
      },
      failure: () => _getTemporaryLink(),
    );
  }

  void _openFile({required dynamic file}) {
    remoteFile.openFile(
      fileContent: file,
      fileName: _currentDocument.link,
      failure: () => onFailureOpenDocument?.call(),
    );
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
