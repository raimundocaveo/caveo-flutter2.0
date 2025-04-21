import 'dart:io';

import 'package:flutter/foundation.dart';

import 'document_model.dart';

class PersonalIdentificationFileModel {
  File? file;
  bool isValid;
  String? documentNumber;

  PersonalIdentificationFileModel({
    required this.file,
    this.isValid = false,
    required this.documentNumber,
  });

  PersonalIdentificationFileModel copyWith({
    File? file,
    bool? isValid,
    String? documentNumber,
  }) {
    return PersonalIdentificationFileModel(
      file: file ?? this.file,
      isValid: isValid ?? this.isValid,
      documentNumber: documentNumber ?? this.documentNumber,
    );
  }
}

class PersonalIdentificationModel extends ChangeNotifier {
  DocumentType documentType;
  late PersonalIdentificationFileModel fileModel;

  PersonalIdentificationModel({
    required this.documentType,
    required this.fileModel,
  });

  PersonalIdentificationModel copyWith({
    DocumentType? documentType,
    PersonalIdentificationFileModel? fileModel,
  }) {
    return PersonalIdentificationModel(
      documentType: documentType ?? this.documentType,
      fileModel: fileModel ?? this.fileModel,
    );
  }
}
