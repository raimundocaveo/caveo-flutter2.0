import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../data/repositories/personal_document_repository.dart';
import '../domain/entities/personal_identification_model.dart';

class PersonalIdentificationViewModel extends ChangeNotifier {
  late final selectFileCommand = Command0(_handleAccessFile);
  late final validatingFileCommand = Command0(_handleValidatingFile);

  PersonalIdentificationModel _personalIdentificationModel =
      PersonalIdentificationModel(
    documentType: DocumentType.drivingLicense,
    fileModel: PersonalIdentificationFileModel(
      file: null,
    ),
  );
  final PersonalDocumentRepository _personalDocumentRepository;

  PersonalIdentificationViewModel(this._personalDocumentRepository);

  void changeDocumentType(DocumentType documentType) {
    _personalIdentificationModel =
        _personalIdentificationModel.copyWith(documentType: documentType);
    notifyListeners();
  }

  void setFileValidation(bool isValid) {
    _personalIdentificationModel = _personalIdentificationModel.copyWith(
        fileModel: PersonalIdentificationFileModel(
      file: _personalIdentificationModel.fileModel.file,
      isValid: isValid,
    ));
    notifyListeners();
  }

  bool get isDrivingLicense =>
      _personalIdentificationModel.documentType == DocumentType.drivingLicense;

  bool get isIdCard =>
      _personalIdentificationModel.documentType == DocumentType.idCard;

  AsyncResult<File> _handleAccessFile() async {
    final result = await FilePicker.platform.pickFiles();

    if (result == null) {
      return Failure(Exception('No file selected'));
    }

    final filePath = result.files.single.path;

    if (filePath == null) {
      return Failure(Exception('File path is null'));
    }

    final file = File(filePath);

    _personalIdentificationModel = _personalIdentificationModel.copyWith(
      fileModel: _personalIdentificationModel.fileModel.copyWith(file: file),
    );

    return Success(file);
  }

  AsyncResult<bool> _handleValidatingFile() async {
    final file = _personalIdentificationModel.fileModel.file;

    if (file == null) {
      return Failure(Exception('File is null'));
    }

    final result = await _personalDocumentRepository.validateDocument(file);

    if (result.isError()) {
      return Failure(Exception('Falha ao validar o documento'));
    }

    return const Success(true);
  }
}
