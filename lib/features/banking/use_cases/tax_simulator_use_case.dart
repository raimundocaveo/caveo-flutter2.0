import 'dart:async';
import 'package:flutter/material.dart';

import '../../../api/routes/taxes_routes.dart';

class TaxSimulateWithoutResponse {
  final double value;
  final double prolabore;
  final double das;
  final double inss;
  final double irrf;
  final double totalTaxes;
  final double taxPercentage;
  final double netIncome;

  TaxSimulateWithoutResponse(
      {required this.value,
      required this.prolabore,
      required this.das,
      required this.inss,
      required this.irrf,
      required this.totalTaxes,
      required this.taxPercentage,
      required this.netIncome});

  factory TaxSimulateWithoutResponse.fromJson(Map<String, dynamic> json) {
    double parseDouble(dynamic value) {
      if (value is num) return value.toDouble();
      if (value is String) return double.tryParse(value.toString()) ?? 0.0;
      return 0.0;
    }

    return TaxSimulateWithoutResponse(
      value: parseDouble(json['value']),
      prolabore: parseDouble(json['prolabore']),
      das: parseDouble(json['das']),
      inss: parseDouble(json['inss']),
      irrf: parseDouble(json['irrf']),
      totalTaxes: parseDouble(json['totalTaxes']),
      taxPercentage: parseDouble(json['taxPercentage']),
      netIncome: parseDouble(json['netIncome']),
    );
  }
}

abstract class TaxSimulatorWithoutBillingUseCaseProtocol {
  Future<TaxSimulateWithoutResponse> execute(
      {required double value, required String documentNumber});
}

class TaxSimulatorWithoutBillingUseCase
    extends TaxSimulatorWithoutBillingUseCaseProtocol {
  final TaxesRoutesProtocol routes;

  TaxSimulatorWithoutBillingUseCase({required this.routes});

  @override
  Future<TaxSimulateWithoutResponse> execute(
      {required double value, required String documentNumber}) async {
    final completer = Completer<Map<String, dynamic>>();

    await routes.simulateTaxWithoutBilling(
      value: value,
      documentNumber: documentNumber,
      success: (result) {
        if (result is Map<String, dynamic>) {
          completer.complete(result);
        } else {
          completer.completeError(Exception('Invalid response format'));
        }
      },
      failure: (error) {
        completer.completeError(Exception('Failed to simulate tax: $error'));
      },
    );

    final response = await completer.future.timeout(
      const Duration(seconds: 10),
      onTimeout: () => throw TimeoutException('Tax simulation timed out'),
    );
    return TaxSimulateWithoutResponse.fromJson(response);
  }
}
