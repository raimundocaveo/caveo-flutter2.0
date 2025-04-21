import 'dart:io';

import 'document_model.dart';

class PersonalIdentificationFileModel {
  final File? file;
  final bool isValid;
  final String? documentNumber;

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

class PersonalIdentificationModel {
  final DocumentType documentType;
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
