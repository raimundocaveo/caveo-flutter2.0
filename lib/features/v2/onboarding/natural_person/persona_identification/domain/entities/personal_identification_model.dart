import 'dart:io';

enum DocumentType {
  idCard,
  drivingLicense,
}

class PersonalIdentificationFileModel {
  final File? file;
  final bool isValid;

  PersonalIdentificationFileModel({
    required this.file,
    this.isValid = false,
  });

  PersonalIdentificationFileModel copyWith({
    File? file,
    bool? isValid,
  }) {
    return PersonalIdentificationFileModel(
      file: file ?? this.file,
      isValid: isValid ?? this.isValid,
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
