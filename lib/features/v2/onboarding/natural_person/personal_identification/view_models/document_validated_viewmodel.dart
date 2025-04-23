import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../services/document_service.dart';

class DocumentValidatedViewModel {
  final DocumentService _documentService;

  DocumentValidatedViewModel(this._documentService);
  late final getDocumentCommand = Command0(_getDocumentData);

  String frontImage = '';
  String backImage = '';

  AsyncResult<Unit> _getDocumentData() async {
    final response = await _documentService.getDocumentData(1);

    if (response.isError()) {
      return Failure(Exception('Error fetching document data'));
    }

    final documentResponse = response.getOrNull();

    if (documentResponse == null) {
      return Failure(Exception('Document data is null'));
    }

    frontImage = documentResponse.frontImage;
    backImage = documentResponse.backImage ?? '';

    return const Success(unit);
  }
}
