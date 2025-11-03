import '../../../support/enums/document_subtype.dart';
import '../../../support/enums/document_type.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/download_file.dart';
import '../../../support/utils/event_trigger.dart';
import '../components/document_item/document_item_view.dart';
import '../components/document_item/documents_item_view_model.dart';
import '../models/business_documents.dart';
import '../models/document_arguments.dart';
import '../models/personal_documents.dart';
import '../models/wallet_data.dart';
import '../models/wallet_document.dart';
import '../use_cases/delete_document_use_case.dart';
import '../use_cases/get_documents_use_case.dart';
import '../use_cases/get_link_temporary_use_case.dart';
import 'wallet_view_controller.dart';

class WalletViewModel extends WalletProtocol
    implements DocumentItemViewModelDelegate {
  // Private Properties
  WalletStruct? _walletStruct;
  BusinessDocuments? _businessDocuments;
  PersonalDocuments? _personalDocuments;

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
  bool get hasStatements => _businessDocuments?.statements.isNotEmpty ?? false;

  @override
  bool get hasPayslip => _personalDocuments?.payslip?.isNotEmpty ?? false;

  @override
  List<DocumentItemViewModelProtocol> get companyDocumentsViewModels {
    final viewModels = _businessDocuments?.documents.map((document) {
      return DocumentItemViewModel(
        document: document,
        documentItemViewModelDelegate: this,
      );
    }).toList();

    return viewModels ?? [];
  }

  @override
  List<DocumentItemViewModelProtocol> get personalDocumentsViewModels {
    final viewModels = _personalDocuments?.documents.map((document) {
      return DocumentItemViewModel(
        document: document,
        documentItemViewModelDelegate: this,
      );
    }).toList();

    return viewModels ?? [];
  }

  List<DocumentItemViewModelProtocol>? get payslipDocumentsViewModels {
    return _personalDocuments?.payslip?.map((document) {
      return DocumentItemViewModel(
        document: document,
        documentItemViewModelDelegate: this,
      );
    }).toList();
  }

  List<DocumentItemViewModelProtocol> get statementDocumentsViewModels {
    final viewModels = _businessDocuments?.statements.map((document) {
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
      success: (wallet) {
        _walletStruct = wallet;

        _businessDocuments = _walletStruct?.business;
        _personalDocuments = _walletStruct?.personal;
        _changeLoadingStatus(false);
        EventTrigger.triggerEvent(event: Event.visualizouCarteira);
      },
      failure: (error) {
        onFailureGetDocuments?.call(error.description);
        _changeLoadingStatus(false);
      },
    );
  }

  @override
  void refreshDocuments() {
    getDocuments();
  }

  @override
  void didTapAddDocument() {
    final arguments = DocumentArguments(
      enterpriseId: enterpriseId,
      hasEnablePayslip: _walletStruct?.hasEnablePayslip ?? false,
      limitSizeDocument:
          _walletStruct?.limitSizeDocument ?? Constants.maxBytesLenghtFile,
    );
    EventTrigger.triggerEvent(event: Event.clicouAddDocCarteira);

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

    if (document.canDoctorRemove) {
      onTapDeleteDocument?.call(document);
      return;
    }

    exclusionNotAllowed?.call();
  }

  @override
  void didTapStatements() {
    onTapStatements?.call(_businessDocuments?.statements ?? []);
    EventTrigger.triggerEvent(event: Event.visualizouDeclaracoes);
  }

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

  @override
  void didTapPayslip() {
    onTapPayslip?.call(_personalDocuments?.payslip ?? []);
    EventTrigger.triggerEvent(event: Event.visualizouHolerite);
  }

  @override
  void didTapShareDocument({required String link}) {}

  @override
  void includeNewDocument(WalletDocument document) {
    if (document.type == DocumentType.personal) {
      EventTrigger.triggerEvent(event: Event.adicionouDocPessoal);
    } else {
      EventTrigger.triggerEvent(event: Event.adicionouDocEmpresa);
    }

    getDocuments();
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

  void _deleteDocument() {
    switch (_currentDocument.type) {
      case DocumentType.personal:
        if (_currentDocument.subtype == DocumentSubtype.payslip) {
          _personalDocuments?.payslip?.remove(_currentDocument);
        } else {
          _personalDocuments?.documents.remove(_currentDocument);
        }

        EventTrigger.triggerEvent(event: Event.excluiuDocPessoal);

        break;
      case DocumentType.company:
        _businessDocuments?.documents.remove(_currentDocument);
        EventTrigger.triggerEvent(event: Event.excluiuDocEmpresa);

        break;
    }

    getDocuments();
  }

  void _updateDocumentLink(String newLink) {
    switch (_currentDocument.type) {
      case DocumentType.personal:
        var index = 0;
        final personalDocuments = _personalDocuments?.documents;
        final personalDocumentsPayslip = _personalDocuments?.payslip;
        final isPayslip = _currentDocument.subtype == DocumentSubtype.payslip;

        if (isPayslip) {
          index = personalDocumentsPayslip?.indexOf(_currentDocument) ?? 0;
          personalDocumentsPayslip?.elementAt(index).link = newLink;
        } else {
          index = personalDocuments?.indexOf(_currentDocument) ?? 0;
          personalDocuments?.elementAt(index).link = newLink;
        }

        break;
      case DocumentType.company:
        if (_currentDocument.subtype == DocumentSubtype.statements) {
          final index =
              _businessDocuments?.statements.indexOf(_currentDocument) ?? 0;
          _businessDocuments?.statements.elementAt(index).link = newLink;
        } else {
          final index =
              _businessDocuments?.documents.indexOf(_currentDocument) ?? 0;
          _businessDocuments?.documents.elementAt(index).link = newLink;
        }
        break;
    }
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

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
