import 'dart:convert';

class MultiplePaymentsResponse {
  final int taxId;
  final String? paymentKey;
  final String paymentStatus;
  final PaymentError? error;

  MultiplePaymentsResponse({
    required this.taxId,
    this.paymentKey,
    required this.paymentStatus,
    this.error,
  });

  factory MultiplePaymentsResponse.fromJson(Map<String, dynamic> json) {
    return MultiplePaymentsResponse(
      taxId: json['taxId'] as int,
      paymentKey: json['paymentKey'] as String?,
      paymentStatus: json['paymentStatus'] as String,
      error: json['error'] != null ? PaymentError.fromJson(jsonDecode(json['error'])) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'taxId': taxId,
      'paymentKey': paymentKey,
      'paymentStatus': paymentStatus,
      'error': error?.toJson(),
    };
  }
}

class PaymentError {
  final String title;
  final String description;
  final String translation;
  final Map<String, dynamic> extraFields;
  final String code;

  PaymentError({
    required this.title,
    required this.description,
    required this.translation,
    required this.extraFields,
    required this.code,
  });

  factory PaymentError.fromJson(Map<String, dynamic> json) {
    return PaymentError(
      title: json['title'] as String,
      description: json['description'] as String,
      translation: json['translation'] as String,
      extraFields: json['extra_fields'] as Map<String, dynamic>,
      code: json['code'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'translation': translation,
      'extra_fields': extraFields,
      'code': code,
    };
  }
}
