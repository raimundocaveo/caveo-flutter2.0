import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../../../support/extensions/string_formatter.dart';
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

  String frontImage = '';
  String? backImage = null;

  AsyncResult<Unit> _getDocumentData() async {
    final documentNumber =
        _personalIdentificationModel.fileModel.documentNumber;

    if (documentNumber == null) {
      return Failure(Exception('Document number is null'));
    }

    final response = await _documentService.getDocumentData(
      documentNumber,
    );

    if (response.isError()) {
      return Failure(Exception('Error fetching document data'));
    }

    final documentResponse = response.getOrNull();

    if (documentResponse == null) {
      return Failure(Exception('Document data is null'));
    }

    frontImage = documentResponse.frontImage;
    backImage = documentResponse.backImage;

    return const Success(unit);
  }
}
