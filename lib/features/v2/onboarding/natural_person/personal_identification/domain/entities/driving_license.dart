import 'document_model.dart';

final class DrivingLicense extends DocumentModel {
  DrivingLicense({
    required super.documentType,
    required super.frontKey,
    super.backKey,
  });

  factory DrivingLicense.create(String? front, String? back) {
    if (front == null) {
      throw ArgumentError('Front key cannot be null');
    }

    return DrivingLicense(
      documentType: DocumentType.drivingLicense,
      frontKey: front,
      backKey: back,
    );
  }
}
