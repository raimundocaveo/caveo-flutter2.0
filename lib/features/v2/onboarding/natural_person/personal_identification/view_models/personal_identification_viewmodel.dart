import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import 'package:uuid/uuid.dart';
import '../data/repositories/personal_document_repository.dart';
import '../domain/entities/document_model.dart';
import '../domain/entities/driving_license.dart';
import '../domain/entities/id_card_model.dart';
import '../domain/entities/personal_identification_model.dart';
import '../services/ocr_service.dart';

class PersonalIdentificationViewModel extends ChangeNotifier {
  late final selectFileCommand = Command0(_handleAccessFile);
  late final validatingFileCommand = Command0(_handleValidatingFile);
  late final kycCommand = Command0(_handleOCR);
  final OCRService _ocrService;

  final PersonalIdentificationModel _personalIdentificationModel;

  final PersonalDocumentRepository _personalDocumentRepository;

  PersonalIdentificationViewModel(this._personalDocumentRepository,
      this._ocrService, this._personalIdentificationModel);

  void changeDocumentType(DocumentType documentType) {
    _personalIdentificationModel.documentType = _personalIdentificationModel
        .copyWith(documentType: documentType)
        .documentType;

    notifyListeners();
  }

  bool get isDrivingLicense =>
      _personalIdentificationModel.documentType == DocumentType.drivingLicense;
  bool get isIdCard =>
      _personalIdentificationModel.documentType == DocumentType.idCard;

  AsyncResult<File> _handleAccessFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result == null) {
      return Failure(Exception('No file selected'));
    }

    final filePath = result.files.single.path;

    if (filePath == null) {
      return Failure(Exception('File path is null'));
    }

    final file = File(filePath);

    _personalIdentificationModel.fileModel =
        _personalIdentificationModel.fileModel.copyWith(
      file: file,
    );

    notifyListeners();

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

    final documentNumber = result.getOrNull();

    if (documentNumber == null) {
      return Failure(Exception('Número do documento inválido'));
    }

    _personalIdentificationModel.fileModel =
        _personalIdentificationModel.fileModel.copyWith(
      isValid: true,
      documentNumber: documentNumber,
    );

    notifyListeners();

    return const Success(true);
  }

  AsyncResult<DocumentModel> _saveIDCard(OCRServiceResponse response) async {
    final result = await _personalDocumentRepository.processDocument(response);

    if (result.isError()) {
      return Failure(Exception('Falha ao salvar o documento'));
    }

    return Success(IdCardModel.create(
      response.front,
      response.back,
    ));
  }

  AsyncResult<DocumentModel> _saveDrivingLicense(
      OCRServiceResponse response) async {
    final file = _personalIdentificationModel.fileModel.file;

    if (file == null) {
      return Failure(Exception('File is null'));
    }

    final result = await _personalDocumentRepository.processDocument(response);

    if (result.isError()) {
      return Failure(Exception('Falha ao salvar o documento'));
    }

    return Success(DrivingLicense.create(
      response.front,
      response.back,
    ));
  }

  AsyncResult<DocumentModel> _handleOCR() async {
    try {
      final ocrType =
          isDrivingLicense ? DocumentType.drivingLicense : DocumentType.idCard;

      final result = await _ocrService.execute(
        type: ocrType,
        sessionId: const Uuid().v4(),
      );

      final documentRecognitionResponse =
          result.getOrNull()?.documentRecognitionResponse;

      if (documentRecognitionResponse == null) {
        return Failure(Exception('Documento inválido'));
      }

      if (ocrType == DocumentType.drivingLicense) {
        return _saveDrivingLicense(documentRecognitionResponse);
      }

      if (ocrType == DocumentType.idCard) {
        return _saveIDCard(documentRecognitionResponse);
      }

      return Failure(Exception('Documento inválido'));
    } on Exception {
      return Failure(Exception('Falha ao iniciar o KYC'));
    }
  }
}
