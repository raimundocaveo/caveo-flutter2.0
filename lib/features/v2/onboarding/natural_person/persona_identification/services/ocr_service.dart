import 'package:result_dart/result_dart.dart';

enum OCRServiceType {
  drivingLicense,
  idCard,
}

abstract interface class OCRService {
  AsyncResult<String> execute({
    required OCRServiceType type,
    required String sessionId,
  });
}
