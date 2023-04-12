import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';
import 'package:image_picker/image_picker.dart';

import '../../../models/file_request.dart';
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
  int? _typeDocument;
  File? _currentFile;
  String _groupValue = '';
  final _controllerTextField = TextEditingController(text: '');

  final Localization l10n;
  final String enterpriseId;
  final int limitSizeDocument;
  final DocumentPickerProtocol documentPicker;
  final SaveDocumentUseCaseProtocol saveDocumentUseCase;

  SendDocumentViewModel({
    required this.l10n,
    required this.enterpriseId,
    required this.documentPicker,
    required this.limitSizeDocument,
    required this.saveDocumentUseCase,
  });

  @override
  bool get hasSend => _hasSend;

  @override
  String get groupValue => _groupValue;

  @override
  TextEditingController get controller => _controllerTextField;

  @override
  bool get isLoadingButton => _isLoadingButton;

  @override
  void radioChange(String? value) {
    _groupValue = value ?? '';

    if (_groupValue == 'Pessoal') {
      _typeDocument = 0;
    } else {
      _typeDocument = 1;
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
          failure: (error) {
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
          failure: (error) {
            onFailureSendDocument?.call(error);
          },
        );
        break;
      case FileSource.documents:
        documentPicker.getLocalFiles(
          success: (file) {
            _verifySize(file);
          },
          failure: (error) {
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

    return name.isEmpty || _currentFile == null || _hasSendRequest || (_typeDocument != 1 && _typeDocument != 0);
  }

  @override
  void updateFileName(String fileName) {
    _fileName = fileName;
    notifyListeners();
  }

  void _saveFile(String base64) {
    _changeLoadingButtonStatus(true);

    saveDocumentUseCase.execute(
      file: FileRequest(
        base64: base64,
        type: _typeDocument ?? 0,
        title: _fileName ?? 'file',
        enterpriseId: int.parse(enterpriseId),
      ),
      success: (document, message) {
        onSuccessAddDocument?.call(message);
        onTapPreviousStep?.call(document);
        _changeLoadingButtonStatus(false);
      },
      failure: (error) {
        onFailureSendDocument?.call(error.description);
        _changeLoadingButtonStatus(false);

        notifyListeners();
      },
    );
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
