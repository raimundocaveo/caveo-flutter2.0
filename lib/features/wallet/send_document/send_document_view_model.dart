import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../localization/localization.dart';
import '../../../models/file_request.dart';
import '../../../support/enums/document_subtype.dart';
import '../../../support/enums/document_type.dart';
import '../../../support/extensions/files_extension.dart';
import '../../../support/utils/document_picker.dart';
import '../../onboarding/form/form_view_controller.dart';
import '../use_cases/save_document_use_case.dart';
import 'send_document_view_controller.dart';

class SendDocumentViewModel extends SendDocumentProtocol {
  bool _isLoadingButton = false;
  bool _hasSendRequest = false;
  bool _hasSend = false;

  String? _fileName;
  File? _currentFile;
  String _groupValue = '';
  DocumentSubtype? _subtypeDocument;
  DocumentType _typeDocument = DocumentType.personal;
  final _controllerTextField = TextEditingController(text: '');

  final Localization l10n;
  final String enterpriseId;
  final int limitSizeDocument;
  final bool _hasEnablePayslip;
  final DocumentPickerProtocol documentPicker;
  final SaveDocumentUseCaseProtocol saveDocumentUseCase;

  SendDocumentViewModel({
    required this.l10n,
    required hasEnablePayslip,
    required this.enterpriseId,
    required this.documentPicker,
    required this.limitSizeDocument,
    required this.saveDocumentUseCase,
  }) : _hasEnablePayslip = hasEnablePayslip;

  @override
  bool get hasSend => _hasSend;

  @override
  String get groupValue => _groupValue;

  @override
  TextEditingController get controller => _controllerTextField;

  @override
  bool get isLoadingButton => _isLoadingButton;

  @override
  bool get hasEnablePayslip => _hasEnablePayslip;

  @override
  void radioChange(String? value) {
    _groupValue = value ?? '';

    if (_groupValue == l10n.walletSendDocumentsPayslipLabel) {
      _subtypeDocument = DocumentSubtype.payslip;
      _typeDocument = DocumentType.personal;
    } else if (_groupValue == l10n.walletSendDocumentsPersonalLabel) {
      _typeDocument = DocumentType.personal;
    } else {
      _typeDocument = DocumentType.company;
    }

    notifyListeners();
  }

  @override
  void didTapAddDocument() {
    _saveFile(_currentFile?.fileToBase64WithPrefix ?? '');
  }

  @override
  void didTapUploadFile() {
    onTapSelectFile?.call();
  }

  @override
  void selectFileSource(FileSource source) {
    switch (source) {
      case FileSource.gallery:
        documentPicker.getPhotoByImageSource(
          imageSource: ImageSource.gallery,
          success: (file) {
            _verifySize(file);
          },
          failure: (error) async {
            await Sentry.captureException(error);
            onFailureSendDocument?.call(error);
          },
        );
        break;
      case FileSource.camera:
        documentPicker.getPhotoByImageSource(
          imageSource: ImageSource.camera,
          success: (file) {
            _verifySize(file);
          },
          failure: (error) async{
            await Sentry.captureException(error);
            onFailureSendDocument?.call(error);
          },
        );
        break;
      case FileSource.documents:
        documentPicker.getLocalFiles(
          success: (file) {
            _verifySize(file);
          },
          failure: (error)async{
            await Sentry.captureException(error); 
            onFailureSendDocument?.call(error);
          },
        );
        break;
    }
    onTapPop?.call();
  }

  @override
  bool get isDisabledButton {
    final name = _fileName ?? '';
    final hasSelectType = (_typeDocument.index != 1 && _typeDocument.index != 0);

    return name.isEmpty || _currentFile == null || _hasSendRequest || hasSelectType;
  }

  @override
  void updateFileName(String fileName) {
    _fileName = fileName;
    notifyListeners();
  }

  @override
  bool selectBoolean(String radioValue) {
    return radioValue == groupValue;
  }

  void _saveFile(String base64) {
    _changeLoadingButtonStatus(true);

    saveDocumentUseCase.execute(
      file: FileRequest(
        base64: base64,
        type: _typeDocument,
        subtype: _subtypeDocument,
        title: _fileName ?? 'file',
        enterpriseId: _enterpriseId,
      ),
      success: (document, message) {
        onSuccessAddDocument?.call(message);
        onTapPreviousStep?.call(document);
        _changeLoadingButtonStatus(false);
      },
      failure: (error) async{
        await Sentry.captureMessage('Erro ao enviar documento: ${error.description}');
        onFailureSendDocument?.call(error.description);
        _changeLoadingButtonStatus(false);
      },
    );
  }

  String? get _enterpriseId {
    if (enterpriseId.isNotEmpty) {
      return enterpriseId;
    }
  }

  Future<void> _verifySize(File file) async {
    if (await file.length() <= limitSizeDocument) {
      _currentFile = file;
      _hasSend = true;
      notifyListeners();
    } else {
      onFailureSendDocument?.call(l10n.documentSizeVerificationLabel);
    }
  }

  void _changeLoadingButtonStatus(bool isLoading) {
    _isLoadingButton = isLoading;
    _hasSendRequest = _isLoadingButton;

    notifyListeners();
  }
}
