import '../../../support/utils/constants.dart';
import '../../../support/utils/download_file.dart';
import '../components/document_item/document_item_view.dart';
import '../components/document_item/documents_item_view_model.dart';
import '../models/document_arguments.dart';
import '../models/wallet_data.dart';
import '../models/wallet_document.dart';
import '../use_cases/delete_document_use_case.dart';
import '../use_cases/get_documents_use_case.dart';
import '../use_cases/get_link_temporary_use_case.dart';
import 'wallet_view_controller.dart';

class WalletViewModel extends WalletProtocol implements DocumentItemViewModelDelegate {
  // Private Properties
  WalletData? _documents;
  bool _isLoading = false;
  bool _hasTemporaryLink = false;

  late WalletDocument _currentDocument;

  // Public Properties
  final String enterpriseId;
  final RemoteFileProtocol remoteFile;
  final GetDocumentsUseCaseProtocol getDocumentUseCase;
  final DeleteDocumentUseCaseProtocol deleteDocumentUseCase;
  final GetLinkTemporaryUseCaseProtocol getTemporaryLinkUseCase;

  // Init
  WalletViewModel({
    required this.remoteFile,
    required this.enterpriseId,
    required this.getDocumentUseCase,
    required this.deleteDocumentUseCase,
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
    final arguments = DocumentArguments(
      enterpriseId: enterpriseId,
      limitSizeDocument: _documents?.limitSizeDocument ?? Constants.maxBytesLenghtFile,
    );

    onTapAddDocument?.call(arguments);
  }

  @override
  void didTapDocument({required WalletDocument document}) {
    showLoadingFile?.call();
    _currentDocument = document;
    _downloadFile();
  }

  @override
  void didTapDeleteDocument({required WalletDocument document}) {
    _currentDocument = document;
    onTapDeleteDocument?.call(document);
  }

  @override
  void deleteDocument() {
    deleteDocumentUseCase.execute(
      documentId: _currentDocument.id.toString(),
      success: () {
        if (_currentDocument.type == DocumentType.personal) {
          _documents?.personalDocuments.remove(_currentDocument);
        } else {
          _documents?.companyDocuments.remove(_currentDocument);
        }
        notifyListeners();
      },
      failure: (error) {},
    );
  }

  @override
  void didTapShareDocument({required String link}) {
    // TODO: implement didTapShareDocument
  }

  @override
  void includeNewDocument(WalletDocument document) {
    if (document.type == DocumentType.personal) {
      _documents?.personalDocuments.add(document);
    } else {
      _documents?.companyDocuments.add(document);
    }
    notifyListeners();
  }

  // Private Functions
  void _getTemporaryLink() {
    getTemporaryLinkUseCase.execute(
      documentId: _currentDocument.id.toString(),
      enterpriseId: _currentDocument.enterpriseId.toString(),
      success: (link) {
        _updateDocumentLink(link);
        _hasTemporaryLink = true;
        _downloadFile();
      },
      failure: (error) {
        dismissLoadingFile?.call();
        onFailureGetTemporaryLink?.call(error.description);
      },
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
        _hasTemporaryLink = false;
        dismissLoadingFile?.call();
      },
      failure: () {
        if (!_hasTemporaryLink) {
          _getTemporaryLink();
        }
      },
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
