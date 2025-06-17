import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart' as kyc;
import 'package:result_dart/result_dart.dart';

import '../../../../../../design-system/tokens.dart';
import '../../../../../../qitech_keys.dart';
import '../domain/entities/document_model.dart';
import 'ocr_service.dart';

class OCRResponseSuccessOutputItem {
  late String value;
  late String documentType;

  OCRResponseSuccessOutputItem({
    required this.value,
    required this.documentType,
  });

  factory OCRResponseSuccessOutputItem.fromJson(Map<String, dynamic> json) {
    return OCRResponseSuccessOutputItem(
        documentType: json['document_type'] as String,
        value: json['ocr_front_key'] ?? json['ocr_back_key'] as String);
  }
}

class OCRResponseSuccessOutput {
  late List<OCRResponseSuccessOutputItem> documentRecognitionResponse;

  OCRResponseSuccessOutput({
    required this.documentRecognitionResponse,
  });

  factory OCRResponseSuccessOutput.fromJson(Map<String, dynamic> json) {
    return OCRResponseSuccessOutput(
      documentRecognitionResponse: (json['DocumentRecognitionResponse'] as List)
          .map((e) => OCRResponseSuccessOutputItem.fromJson(e))
          .toList(),
    );
  }
}

class OCRQitechImpl implements OCRService {
  final kyc.FlutterKycQitech kycPlugin;

  OCRQitechImpl() : kycPlugin = kyc.FlutterKycQitech();

  kyc.CaaSDocumentType getDocumentType(DocumentType type) {
    switch (type) {
      case DocumentType.drivingLicense:
        return kyc.CaaSDocumentType.cnh;
      case DocumentType.idCard:
        return kyc.CaaSDocumentType.rg;
      default:
        throw Exception('Unsupported document type');
    }
  }

  @override
  AsyncResult<OCRServiceOutput> execute({
    required DocumentType type,
    required String sessionId,
  }) async {
    try {
      final brandColor = Tokens.colors.brand.s700;
      final brandColorString =
          '#${brandColor.value.toRadixString(16).substring(2)}';

      final result = await kycPlugin.startOcr(
        QitechApiKeys.ocrKey,
        getDocumentType(type),
        sessionId,
        brandColorString,
        '#ffffff',
        kReleaseMode
            ? kyc.CaaSEnvironment.production
            : kyc.CaaSEnvironment.sandbox,
        false,
        false,
      );

      if (result == null) {
        return Failure(Exception('Failed to start OCR'));
      }

      final parsedData = OCRResponseSuccessOutput.fromJson(jsonDecode(result));
      final frontValue = parsedData.documentRecognitionResponse
          .firstWhere((element) => element.documentType.contains('front'))
          .value;

      final backValue = parsedData.documentRecognitionResponse
          .firstWhere((element) => element.documentType.contains('back'))
          .value;
      return Success(
        OCRServiceOutput(
          documentRecognitionResponse: OCRServiceResponse(
            back: backValue,
            documentType: type,
            front: frontValue,
          ),
        ),
      );
    } on Exception {
      return Failure(Exception('Failed to start OCR'));
    }
  }
}
