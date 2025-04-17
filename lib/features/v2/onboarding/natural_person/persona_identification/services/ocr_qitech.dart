import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart' as kyc;
import 'package:result_dart/result_dart.dart';

import '../../../../../../qitech_keys.dart';
import 'ocr_service.dart';

class OCRQitechImpl implements OCRService {
  final kyc.FlutterKycQitech kycPlugin;

  OCRQitechImpl() : kycPlugin = kyc.FlutterKycQitech();

  kyc.CaaSDocumentType getDocumentType(OCRServiceType type) {
    switch (type) {
      case OCRServiceType.drivingLicense:
        return kyc.CaaSDocumentType.cnh;
      case OCRServiceType.idCard:
        return kyc.CaaSDocumentType.rg;
      default:
        throw Exception('Unsupported document type');
    }
  }

  @override
  AsyncResult<String> execute({
    required OCRServiceType type,
    required String sessionId,
  }) async {
    try {
      final result = await kycPlugin.startOcr(
        QitechApiKeys.faceReconKey,
        getDocumentType(type),
        sessionId,
        '#111827',
        '#ffffff',
        kyc.CaaSEnvironment.sandbox,
        false,
        false,
      );

      if (result == null) {
        return Failure(Exception('Failed to start OCR'));
      }

      return Success(result);
    } on Exception {
      return Failure(Exception('Failed to start OCR'));
    }
  }
}
