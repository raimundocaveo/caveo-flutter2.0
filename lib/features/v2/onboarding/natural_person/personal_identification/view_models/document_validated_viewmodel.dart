import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../domain/entities/personal_identification_model.dart';
import '../services/document_service.dart';

class DocumentValidatedViewModel {
  final DocumentService _documentService;
  final PersonalIdentificationModel _personalIdentificationModel;

  DocumentValidatedViewModel(
    this._documentService,
    this._personalIdentificationModel,
  );

  late final getDocumentCommand = Command0(_getDocumentData);

  String? frontImageUrl() {
    return _personalIdentificationModel.frontImage;
  }

  String? backImageUrl() {
    return _personalIdentificationModel.backImage;
  }

  AsyncResult<Unit> _getDocumentData() async {
    final documentNumber =
        _personalIdentificationModel.fileModel.documentNumber;

    if (documentNumber == null) {
      return Failure(Exception('Document number is null'));
    }

    final backImage = _personalIdentificationModel.backImage;
    final frontImage = _personalIdentificationModel.frontImage;

    if (frontImage == null) {
      return Failure(Exception('Front image is null'));
    }

    final response = await _documentService.getDocumentData(
      frontImage,
      backImage,
    );

    if (response.isError()) {
      return Failure(Exception('Error fetching document data'));
    }

    final documentResponse = response.getOrNull();

    if (documentResponse == null) {
      return Failure(Exception('Document data is null'));
    }

    _personalIdentificationModel.frontImage = documentResponse.frontImage;
    _personalIdentificationModel.backImage = documentResponse.backImage;

    return const Success(unit);
  }
}
