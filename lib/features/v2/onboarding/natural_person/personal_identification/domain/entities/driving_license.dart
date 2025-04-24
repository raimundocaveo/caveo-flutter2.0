import 'document_model.dart';

final class DrivingLicense extends DocumentModel {
  DrivingLicense({
    required super.documentType,
    required super.frontKey,
  });

  factory DrivingLicense.create(String? front) {
    if (front == null) {
      throw ArgumentError('Front key cannot be null');
    }

    return DrivingLicense(
      documentType: DocumentType.drivingLicense,
      frontKey: front,
    );
  }
}
