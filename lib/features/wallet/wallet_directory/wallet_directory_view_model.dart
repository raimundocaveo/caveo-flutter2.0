import '../../../support/utils/download_file.dart';
import '../components/document_item/document_item_view.dart';
import '../components/document_item/documents_item_view_model.dart';
import '../models/wallet_directory_arguments.dart';
import '../models/wallet_document.dart';
import '../use_cases/delete_document_use_case.dart';
import '../use_cases/get_link_temporary_use_case.dart';
import 'wallet_directory_view_controller.dart';

class WalletDirectoryViewModel extends WalletDirectoryProtocol
    implements DocumentItemViewModelDelegate {
  late WalletDocument _currentDocument;
  bool _hasTemporaryLink = false;

  final RemoteFileProtocol remoteFile;
  final WalletDirectoryArguments arguments;
  final DeleteDocumentUseCaseProtocol deleteDocumentUseCase;
  final GetLinkTemporaryUseCaseProtocol getTemporaryLinkUseCase;

  WalletDirectoryViewModel({
    required this.remoteFile,
    required this.deleteDocumentUseCase,
    required this.getTemporaryLinkUseCase,
    required this.arguments,
  });

  @override
  String get pageTitle => arguments.pageTitle;

  @override
  void didTapDeleteDocument({required WalletDocument document}) {
    _currentDocument = document;
    onTapDeleteDocument?.call();
  }

  @override
  void didTapDocument({required WalletDocument document}) {
    showLoadingFile?.call();
    _currentDocument = document;
    _downloadFile();
  }

  @override
  void didTapShareDocument({required String link}) {}

  @override
  List<DocumentItemViewModelProtocol> get documentsItemViewModels {
    return arguments.documents.map((document) {
      return DocumentItemViewModel(
        document: document,
        documentItemViewModelDelegate: this,
      );
    }).toList();
  }

  void _deleteDocument() {
    arguments.documents.remove(_currentDocument);
  }

  void _downloadFile() {
    remoteFile.download(
      url: _currentDocument.link,
      success: (file) {
        _hasTemporaryLink = false;
        _openFile(file: file);
      },
      failure: () {
        if (!_hasTemporaryLink) {
          _getTemporaryLink();
        } else {
          // Se já tentou obter link temporário e ainda falhou, mostrar erro
          dismissLoadingFile?.call();
          onFailureOpenDocument?.call();
        }
      },
    );
  }

  void _openFile({required dynamic file}) {
    remoteFile.openFile(
      fileContent: file,
      fileName: _currentDocument.link,
      success: (_) {
        // Remover loading apenas quando o arquivo for aberto com sucesso
        dismissLoadingFile?.call();
      },
      failure: () {
        // Remover loading mesmo em caso de falha ao abrir
        dismissLoadingFile?.call();
        onFailureOpenDocument?.call();
      },
    );
  }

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
    final index = arguments.documents.indexOf(_currentDocument);
    arguments.documents.elementAt(index).link = newLink;
  }

  @override
  bool get hasDocuments => arguments.documents.isNotEmpty;

  @override
  void deleteDocument() {
    deleteDocumentUseCase.execute(
      documentId: _currentDocument.id.toString(),
      success: () {
        _deleteDocument();
        notifyListeners();
      },
      failure: (error) {
        onFailureDeleteDocument?.call(error.description);
      },
    );
  }
}
