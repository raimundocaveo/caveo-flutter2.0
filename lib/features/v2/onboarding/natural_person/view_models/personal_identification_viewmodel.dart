import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../domain/entities/personal_identification_model.dart';

class PersonalIdentificationViewModel extends ChangeNotifier {
  late final selectFileCommand = Command0(_handleAccessFile);
  PersonalIdentificationModel _personalIdentificationModel;

  PersonalIdentificationViewModel({
    required PersonalIdentificationModel personalIdentificationModel,
  }) : _personalIdentificationModel = personalIdentificationModel;

  void changeDocumentType(DocumentType documentType) {
    _personalIdentificationModel =
        _personalIdentificationModel.copyWith(documentType: documentType);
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

    _personalIdentificationModel.copyWith(
      fileModel: _personalIdentificationModel.fileModel.copyWith(file: file),
    );

    return Success(file);
  }
}
