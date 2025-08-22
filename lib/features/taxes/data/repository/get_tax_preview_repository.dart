import 'package:result_dart/result_dart.dart';

abstract class GetTaxPreviewRepository {
  AsyncResult<double> getTaxPreview(String documentNumber);
}
