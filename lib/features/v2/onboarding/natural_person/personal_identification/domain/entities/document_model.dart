enum DocumentType {
  idCard,
  drivingLicense,
}

base class DocumentModel {
  DocumentType documentType;
  String frontKey;
  String? backKey;

  DocumentModel({
    required this.documentType,
    required this.frontKey,
    this.backKey,
  });

  factory DocumentModel.create(
    DocumentType documentType, {
    required String frontKey,
    String? backKey,
  }) {
    if (frontKey.isEmpty) {
      throw ArgumentError('Invalid document');
    }

    if (documentType == DocumentType.idCard) {}

    return DocumentModel(
      documentType: documentType,
      frontKey: frontKey,
      backKey: backKey,
    );
  }
}
