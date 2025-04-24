import 'document_model.dart';

final class IdCardModel extends DocumentModel {
  IdCardModel._({
    required super.documentType,
    required super.backKey,
    required super.frontKey,
  });

  factory IdCardModel.create(String? front, String? back) {
    if (front == null || back == null) {
      throw ArgumentError('Front and back keys cannot be null');
    }
    return IdCardModel._(
      documentType: DocumentType.idCard,
      frontKey: front,
      backKey: back,
    );
  }
}
